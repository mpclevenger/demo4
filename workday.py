"""Workday loader: one Excel file with one row per worker. Fills person and team."""
import re

from app.db import person, team
from app.loaders.common import LoadError, add_note, clean, insert_rows, note_skipped, read_excel_all

# Our column -> header in the Workday file. Fix a header here if Workday renames it.
HEADERS = {
    "empid": "empid",
    "name": "name",
    "email": "email",
    "manager_name": "manager name",
    "worker_type": "worker type",
    "level": "level",
    "country": "country",
    "time_in_job": "length of time in job",
    "time_with_company": "length of time with company",
}

# The level that marks a team leader. Teams are built around people at this level.
LEVEL_OF_TEAM_LEADER = "4"
# The level just above the team leaders. It gives each team its l3_leader.
LEVEL_ABOVE_TEAM_LEADER = "3"
# Who is in scope. List the people at the top of the organizations you want, by empid or by name,
# for example ["100234"] or ["Jane Doe", "100777"]. Only they and everyone who reports up to them
# are loaded; everyone else in the file is left out. Leave the list empty to load everyone.
SCOPE_LEADERS = []


def _plain_number(value):
    """Text like '4.0' becomes '4' (Excel sometimes stores whole numbers as decimals)."""
    text = clean(value)
    if text and re.fullmatch(r"\d+\.0+", text):
        return text.split(".")[0]
    return text


def _years(value):
    """Turn a length of time into decimal years. Accepts a number (years) or text such as
    '3 year(s), 2 month(s)'. Returns None if it cannot be read."""
    text = clean(value)
    if text is None:
        return None
    try:
        return float(text)
    except ValueError:
        pass
    years = re.search(r"(\d+(?:\.\d+)?)\s*year", text, re.IGNORECASE)
    months = re.search(r"(\d+(?:\.\d+)?)\s*month", text, re.IGNORECASE)
    if not years and not months:
        return None
    return (float(years.group(1)) if years else 0) + (float(months.group(1)) if months else 0) / 12


def _id_or_none(value):
    """An empid as text, or None when the cell is empty (pandas shows empty text as NaN)."""
    return value if isinstance(value, str) else None


def _first_at_level(empid, people, level):
    """Walk up the reporting line starting at this person (the person themselves counts) and return the
    empid of the first person at the given level. Returns None if no one up the line is at that level."""
    visited = set()
    current = empid
    while current is not None and current not in visited:
        visited.add(current)
        row = people[current]
        if row["level"] == level:
            return current
        current = _id_or_none(row["manager_empid"])
    return None


def _reports_to(empid, people, leaders):
    """True when this person is one of the leaders or reports up to one of them."""
    visited = set()
    current = empid
    while current is not None and current not in visited:
        if current in leaders:
            return True
        visited.add(current)
        current = _id_or_none(people[current]["manager_empid"])
    return False


def _scope_leader_ids(frame, by_name):
    """Turn SCOPE_LEADERS (empids or names) into empids found in the file."""
    empids = set(frame["empid"])
    found = set()
    for leader in SCOPE_LEADERS:
        text = str(leader).strip()
        named = by_name.get(text.lower(), [])
        if text in empids:
            found.add(text)
        elif len(named) == 1:
            found.add(named[0])
        elif len(named) > 1:
            raise LoadError(f"Workday file: the scope leader '{text}' matches more than one person. "
                            "Use the empid in SCOPE_LEADERS instead of the name.")
        else:
            raise LoadError(f"Workday file: the scope leader '{text}' (SCOPE_LEADERS in app/loaders/workday.py) "
                            "was not found by empid or by name.")
    return found


def load(conn, month, paths):
    frame = read_excel_all(paths["workday"], HEADERS, "Workday file")
    frame["empid"] = frame["empid"].map(_plain_number)
    rows_read = len(frame)
    frame = frame[frame["empid"].notna()].drop_duplicates(subset="empid")
    note_skipped(rows_read - len(frame), "because the empid was empty or repeated")
    frame["email"] = frame["email"].map(lambda v: clean(v).lower() if clean(v) else None)
    frame["level"] = frame["level"].map(_plain_number)
    if not (frame["level"] == LEVEL_OF_TEAM_LEADER).any():
        found = sorted({v for v in frame["level"] if isinstance(v, str)})
        raise LoadError(f"Workday file: nobody has level '{LEVEL_OF_TEAM_LEADER}', so no teams can be built. "
                        f"Values found in the level column: {', '.join(found) or '(none)'}")
    frame["time_in_job_years"] = frame["time_in_job"].map(_years)
    frame["time_with_company_years"] = frame["time_with_company"].map(_years)

    # Find each person's manager by name. A name used by two people cannot be matched reliably:
    # those people get no manager and the names are listed in the load message.
    by_name = {}
    for empid, name in zip(frame["empid"], frame["name"]):
        if clean(name):
            by_name.setdefault(clean(name).lower(), []).append(empid)
    duplicates = sorted(n for n, ids in by_name.items() if len(ids) > 1)
    if duplicates:
        add_note(f"Duplicate worker names (managers with these names were not matched): {', '.join(duplicates)}")

    def manager_of(name):
        ids = by_name.get((clean(name) or "").lower(), [])
        return ids[0] if len(ids) == 1 else None

    frame["manager_empid"] = frame["manager_name"].map(manager_of)

    # Keep only the people in scope: the scope leaders and everyone who reports up to them.
    if SCOPE_LEADERS:
        leaders = _scope_leader_ids(frame, by_name)
        everyone = {row["empid"]: row for row in frame.to_dict("records")}
        in_scope = {e for e in everyone if _reports_to(e, everyone, leaders)}
        add_note(f"{len(everyone) - len(in_scope)} people outside the scope leaders' organizations were left out")
        frame = frame[frame["empid"].isin(in_scope)].copy()
        # A scope leader's own manager is outside the scope, so that link is dropped.
        frame["manager_empid"] = frame["manager_empid"].map(lambda m: m if m in in_scope else None)
        if not (frame["level"] == LEVEL_OF_TEAM_LEADER).any():
            raise LoadError(f"Workday file: nobody under the scope leaders has level '{LEVEL_OF_TEAM_LEADER}', "
                            "so no teams can be built. Check SCOPE_LEADERS in app/loaders/workday.py.")

    # Work out each person's team.
    people = {row["empid"]: row for row in frame.to_dict("records")}
    frame["team_id"] = [_first_at_level(e, people, LEVEL_OF_TEAM_LEADER) for e in frame["empid"]]
    without_team = int(frame["team_id"].isna().sum())
    if without_team:
        add_note(f"{without_team} people do not reach level {LEVEL_OF_TEAM_LEADER} and have no team")

    # One team row per team leader, with the first person at the level above (going up the reporting line).
    team_rows = []
    for row in people.values():
        if row["level"] != LEVEL_OF_TEAM_LEADER:
            continue
        boss_id = _id_or_none(row["manager_empid"])
        boss_id = _first_at_level(boss_id, people, LEVEL_ABOVE_TEAM_LEADER) if boss_id else None
        team_rows.append({"team_id": row["empid"], "snapshot_month": month, "l4_leader": clean(row["name"]),
                          "l3_leader": clean(people[boss_id]["name"]) if boss_id else None,
                          "l3_leader_id": boss_id})
    if team_rows:
        conn.execute(team.insert(), team_rows)

    return insert_rows(conn, person, frame, month, set())
