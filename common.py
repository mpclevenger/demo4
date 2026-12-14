"""Helpers shared by all loaders: reading files, checking headers, converting values, inserting rows."""
import codecs
import hashlib
import re

import pandas as pd
from sqlalchemy import Boolean, Date, DateTime, Float, Integer, delete, select

from app.db import postmortem

BATCH_SIZE = 5000      # rows per database insert
CHUNK_SIZE = 20000     # rows per read from a big CSV

# Notes that a loader wants shown in the load message (for example "2 duplicate names").
# load_source clears this list before each load and joins it into the message.
NOTES = []

TRUE_WORDS = {"t", "true", "yes", "y", "1", "1.0"}
FALSE_WORDS = {"f", "false", "no", "n", "0", "0.0"}


class LoadError(ValueError):
    """A problem with a file that the loaders explain in plain English (shown to the user as written)."""


def add_note(text):
    NOTES.append(text)


def note_skipped(count, reason):
    """Add a load note such as "3 rows skipped because ..." (nothing is added when the count is 0)."""
    if count > 0:
        add_note(f"{count} {'row' if count == 1 else 'rows'} skipped {reason}")


# --- Reading files -----------------------------------------------------------
def _pick_columns(found, headers, label):
    """Match each expected source header to a column in the file (ignoring case and spaces at the ends).
    Returns {actual column name in file: our column name}. Raises LoadError if one is missing."""
    lookup = {str(c).strip().lower(): c for c in found}
    rename = {}
    for ours, source_header in headers.items():
        actual = lookup.get(source_header.strip().lower())
        if actual is None:
            raise LoadError(f"{label}: expected column '{source_header}' was not found. "
                             f"Columns in the file: {', '.join(str(c) for c in found)}")
        rename[actual] = ours
    return rename


def _csv_encoding(path):
    """'utf-8-sig' normally. If the file is not valid UTF-8 (typical for a CSV saved by Excel), 'cp1252'."""
    decoder = codecs.getincrementaldecoder("utf-8-sig")()
    try:
        with open(path, "rb") as handle:
            while block := handle.read(1024 * 1024):
                decoder.decode(block)
            decoder.decode(b"", final=True)
    except UnicodeDecodeError:
        return "cp1252"
    return "utf-8-sig"


def csv_headers(path):
    """The header names in a CSV file, as written in the file."""
    return list(pd.read_csv(path, nrows=0, encoding=_csv_encoding(path)).columns)


def read_csv_chunks(path, headers, label, columns=None):
    """Yield the CSV in chunks as text-only DataFrames using our column names.
    columns: optional list of our column names to read (default: all in headers)."""
    wanted = headers if columns is None else {k: headers[k] for k in columns}
    encoding = _csv_encoding(path)
    found = pd.read_csv(path, nrows=0, encoding=encoding).columns
    rename = _pick_columns(found, wanted, label)
    reader = pd.read_csv(path, usecols=list(rename), dtype=str, na_values=[""], keep_default_na=False,
                         encoding=encoding, chunksize=CHUNK_SIZE)
    for chunk in reader:
        yield chunk.rename(columns=rename)


def read_csv_all(path, headers, label):
    """Read a whole (small) CSV into one DataFrame."""
    chunks = list(read_csv_chunks(path, headers, label))
    if not chunks:
        return pd.DataFrame(columns=list(headers))
    return pd.concat(chunks, ignore_index=True)


def read_excel_all(path, headers, label):
    """Read the first sheet of an Excel file into a text-only DataFrame using our column names."""
    frame = pd.read_excel(path, dtype=str)
    rename = _pick_columns(frame.columns, headers, label)
    return frame[list(rename)].rename(columns=rename)


# --- Small text helpers --------------------------------------------------------
def clean(value):
    """Text with spaces trimmed, or None when empty or missing."""
    if value is None or pd.isna(value):
        return None
    text = str(value).strip()
    return text or None


def hash_key(*values):
    """sha256 of the values joined with '|' (missing values count as empty text)."""
    text = "|".join("" if v is None or pd.isna(v) else str(v) for v in values)
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def split_list(cell):
    """Split a cell holding several items separated by commas, semicolons or line breaks."""
    if clean(cell) is None:
        return []
    return [part.strip() for part in re.split(r"[,;\n]+", str(cell)) if part.strip()]


def link_parts(cell):
    """Take a postmortem cell: a plain link, or an Excel formula =HYPERLINK("link","title").
    Returns (link, title); title is None for a plain link."""
    text = clean(cell)
    if text is None:
        return None, None
    formula = re.match(r'^=\s*HYPERLINK\(\s*"([^"]*)"\s*(?:[,;]\s*"([^"]*)")?\s*\)$', text, re.IGNORECASE)
    if formula:
        return formula.group(1).strip() or None, (formula.group(2) or "").strip() or None
    return text, None


def postmortem_id(link):
    """The postmortem id is the text after the last ':' in the link."""
    if not link:
        return None
    return link.rsplit(":", 1)[-1].strip() or None


def upsert_postmortems(conn, month, found):
    """Save postmortem rows. found = {postmortem_id: (title, link)}. Replaces rows with the same id.
    When the new title is empty, the title already saved for that id is kept."""
    ids = list(found)
    old_titles = {}
    for start in range(0, len(ids), 500):
        part = ids[start:start + 500]
        for pid, old in conn.execute(select(postmortem.c.postmortem_id, postmortem.c.title).where(
                postmortem.c.snapshot_month == month, postmortem.c.postmortem_id.in_(part))):
            old_titles[pid] = old
        conn.execute(delete(postmortem).where(postmortem.c.snapshot_month == month,
                                              postmortem.c.postmortem_id.in_(part)))
    rows = [{"postmortem_id": i, "snapshot_month": month, "title": clean(t) or old_titles.get(i), "link": link}
            for i, (t, link) in found.items()]
    for start in range(0, len(rows), BATCH_SIZE):
        conn.execute(postmortem.insert(), rows[start:start + BATCH_SIZE])


# --- Converting text columns to the database types ------------------------------
def _convert(series, column, keep_empty=False):
    """Convert one text column to a list of Python values matching the table column type.
    Missing or unreadable values become None (stored as NULL), never NaN, 0 or False."""
    kind = column.type
    series = series.astype(object)
    if isinstance(kind, Boolean):
        words = [None if v is None or pd.isna(v) else str(v).strip().lower() for v in series]
        return [True if w in TRUE_WORDS else (False if w in FALSE_WORDS else None) for w in words]
    if isinstance(kind, (DateTime, Date)):
        # Any mix of time zones is converted to UTC, then the zone is dropped (stored as plain UTC).
        stamps = pd.to_datetime(series, format="mixed", errors="coerce", utc=True).dt.tz_localize(None)
        if isinstance(kind, DateTime):
            return [None if pd.isna(s) else s.to_pydatetime() for s in stamps]
        return [None if pd.isna(s) else s.date() for s in stamps]
    if isinstance(kind, (Integer, Float)):
        numbers = pd.to_numeric(series, errors="coerce")
        if isinstance(kind, Integer):
            numbers = numbers.round().astype("Int64")
        return [None if pd.isna(n) else n for n in numbers.astype(object)]
    if keep_empty:
        return ["" if v is None or pd.isna(v) else str(v).strip() for v in series]
    return [clean(v) for v in series]


def insert_rows(conn, table, frame, month, seen, empty_text_columns=()):
    """Insert a DataFrame (our column names) into a table for the month, in batches.
    Rows with an empty key, or whose key was already inserted in this load (kept in the set `seen`), are skipped.
    Columns named in empty_text_columns keep empty text as "" instead of missing (for key columns).
    Returns the number of rows inserted."""
    key_names = [c.name for c in table.primary_key.columns if c.name != "snapshot_month"]
    columns = [c for c in table.columns if c.name in frame.columns]
    data = {c.name: _convert(frame[c.name], c, c.name in empty_text_columns) for c in columns}
    rows = []
    for values in zip(*data.values()):
        row = dict(zip(data, values))
        key = tuple(row[k] for k in key_names)
        if None in key or key in seen:
            continue
        seen.add(key)
        row["snapshot_month"] = month
        rows.append(row)
    for start in range(0, len(rows), BATCH_SIZE):
        conn.execute(table.insert(), rows[start:start + BATCH_SIZE])
    return len(rows)
