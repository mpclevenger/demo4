"""Vulnerabilities loader: a large CSV export from Databricks. Fills vulnerability.
Only one datekey from the file is kept: the snapshot month's (the export's datekey is YYYYMM)."""
import pandas as pd

from app.db import vulnerability
from app.loaders.common import (LoadError, add_note, csv_headers, hash_key, insert_rows, note_skipped,
                                read_csv_chunks)

# Our column -> header in the file. Fix a header here if the export renames it.
HEADERS = {
    "datekey": "datekey",
    "datasource": "datasource",
    "account_id": "account_id",
    "asset_id": "asset_id",
    "vulns_asset_name": "vulns_asset_name",
    "asset_name": "asset_name",
    "cve_name": "cve_name",
    "cve_severity": "cve_severity",
    "cve_published": "cve_published",
    "has_exploit": "has_exploit",
    "has_cisa_kev_exploit": "has_cisa_kev_exploit",
    "epss_severity": "exploitation_probability_severity_epss",
    "epss": "exploitation_probability_epss",
    "epss_percentile": "exploitation_probability_percentile_epss",
    "first_detected": "first_detected",
    "last_detected": "last_detected",
    "publish_timestamp": "publish_timestamp",
    "resolved_at": "resolved_at",
    "compliant": "compliant",
    "compliance_due_date": "compliance_due_date",
    "remediation": "remediation",
    "location_path": "location_path",
    "component": "component",
    "version": "version",
    "fixed_version": "fixed_version",
    "detection_method": "detection_method",
    "subscription_name": "subscription_name",
    "patch_type": "patch_type",
    "l2org": "l2org",
    "l3org": "l3org",
    "l4org": "l4org",
    "l5org": "l5org",
    "sbu": "sbu",
    "department": "department",
    "external_exposure": "external_exposure",
    "responsibility_group": "responsibility_group",
    "end_of_life": "end_of_life",
    "end_of_life_timestamp": "end_of_life_timestamp",
    "operating_system": "operating_system",
    "operating_system_distribution": "operating_system_distribution",
    "container_registry": "container_registry",
    "container_repository": "container_repository",
    "remediation_compliance_status": "remediation_compliance_status",
    "score": "score",
    "risk_score": "risk_score",
    "file_modification_time": "file_modification_time",
    "source_file": "source_file",
}

# The export has spelled five headers wrongly. The correct spellings are in HEADERS above; a file that
# still arrives with the old spellings below is read as well, so either version of the export loads.
OLD_SPELLINGS = {
    "epss_severity": "exploitation_proababilty_severity_epss",
    "epss": "exploitation_proababilty_epss",
    "epss_percentile": "exploitation_proababilty_percentile_epss",
    "compliant": "complaint",
    "responsibility_group": "responsibilitiy_group",
}


def _headers_in(path):
    """HEADERS, using an old spelling for a column only when the file has the old one and not the new one."""
    in_file = {name.strip().lower() for name in csv_headers(path)}
    headers = dict(HEADERS)
    for column, old in OLD_SPELLINGS.items():
        if headers[column].lower() not in in_file and old.lower() in in_file:
            headers[column] = old
    return headers


def _one_date(value):
    """One datekey as a date. The export uses YYYYMM (202611), which is kept as the first day of that
    month. A full date (20261130 or 2026-11-30) is also read. Anything else is missing."""
    value = str(value).strip()
    if value.isdigit() and len(value) == 6:
        parsed = pd.to_datetime(value, format="%Y%m", errors="coerce")
    elif value.isdigit() and len(value) == 8:
        parsed = pd.to_datetime(value, format="%Y%m%d", errors="coerce")
    else:
        parsed = pd.to_datetime(value, errors="coerce")
    return None if pd.isna(parsed) else parsed.date()


def _dates(series):
    """Read the datekey column as dates. A file has few different datekeys, so each is read once."""
    read = {value: _one_date(value) for value in series.dropna().unique()}
    return series.map(read)


def _choose_datekey(path, headers, month):
    """First pass: read only the datekey column and pick the datekey for the snapshot month (the last
    one, if the file has several days in the month). If none fall in the month, pick the last in the file."""
    found = set()
    for chunk in read_csv_chunks(path, headers, "Vulnerabilities file", columns=["datekey"]):
        found.update(_dates(chunk["datekey"]).dropna().unique())
    if not found:
        raise LoadError("Vulnerabilities file: no readable datekey values were found.")
    in_month = [d for d in found if d.strftime("%Y-%m") == month]
    if in_month:
        return max(in_month)
    chosen = max(found)
    add_note(f"No datekey falls in {month}; kept the last datekey in the file ({chosen}).")
    return chosen


def load(conn, month, paths):
    path = paths["vulnerabilities"]
    headers = _headers_in(path)
    datekey = _choose_datekey(path, headers, month)
    seen = set()
    total = 0
    kept = 0            # rows of the chosen datekey, before dropping repeats
    for chunk in read_csv_chunks(path, headers, "Vulnerabilities file"):
        chunk = chunk[_dates(chunk["datekey"]) == datekey].copy()
        chunk["datekey"] = datekey.isoformat()      # stored as a full date, whatever form the file used
        chunk["vuln_key"] = [hash_key(*parts) for parts in zip(
            chunk["asset_id"], chunk["cve_name"], chunk["component"], chunk["version"], chunk["location_path"])]
        kept += len(chunk)
        total += insert_rows(conn, vulnerability, chunk, month, seen)
    note_skipped(kept - total, "because the same asset, CVE, component, version and path appeared more than once")
    return total
