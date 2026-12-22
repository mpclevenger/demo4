"""
Process the HR (Workday) file.

Reads the Workday export, keeps only the approved columns, cleans them, and maps
every worker to their L4 team and L3 leader. No metrics are calculated here.

Run:
    python process_workday.py workday.xlsx 2026-12

Writes to the output folder (default: .\\output):
    person_<month>.csv       one row per worker: retained columns plus team
    exceptions_<month>.csv   workers the script could not place, and why

Other datasets join to person_<month>.csv on email (lowercase), or on the
worker name where a dataset only has a name.
"""
import argparse
import re
import sys
from pathlib import Path

import pandas as pd

# ---------------------------------------------------------------------------
# 1. Settings - update these if the file changes
# ---------------------------------------------------------------------------
HEADER_ROW = 1   # row number in Excel that holds the headers

# Columns kept from the Workday file:  header in the file -> name we save it as.
# Matching ignores capital letters, apostrophes and extra spaces.
# Any column not listed here is never read into the output.
HEADERS = {
    "FDS_CF_ESI_SAM_ACCOUNT": "empid",
    "Worker": "worker",
    "Email - Work": "email",
    "Length of Service - Worker": "length_of_service_years",
    "Length of Service - Worker - By Tenure Category": "tenure_category",
    "Time in Job Profile": "time_in_job_profile_years",
    "Workers Manager": "manager",
    "Supervisory Organization": "supervisory_org",
    "Top Level Supervisory": "top_level_supervisory",
    "Executive Level Supervisory": "executive_level_supervisory",
    "Department": "department",
    "Worker Type": "worker_type",
    "Location Address - Country": "country",
    "SBU": "sbu",
    "Number of Direct Reports": "direct_reports",
    "Organization Level from Top": "org_level",
    "Intern/Temp/Fixed Term - Proposed End Employment Date": "proposed_end_date",
}

L4_LEVEL = "4"     # "organization level from top" value for an L4 leader
L3_LEVEL = "3"     # and for an L3 leader
LEADER_MUST_BE_MANAGER = True   # a leader must also have direct reports (Number of Direct Reports not blank or 0)

# Location Address - Country is not saved. It is only used to fill gdpr_applies (Yes/No).
# EU member states, plus Iceland, Liechtenstein and Norway (EEA), plus the UK (UK GDPR).
GDPR_COUNTRIES = [
    "austria", "belgium", "bulgaria", "croatia", "cyprus", "czechia", "czech republic",
    "denmark", "estonia", "finland", "france", "germany", "greece", "hungary", "ireland",
    "italy", "latvia", "lithuania", "luxembourg", "malta", "netherlands", "poland",
    "portugal", "romania", "slovakia", "slovenia", "spain", "sweden",
    "iceland", "liechtenstein", "norway",
    "united kingdom", "united kingdom of great britain and northern ireland",
]

# Optional: keep only these leaders and everyone reporting up to them.
# Use the SAM account or the exact Worker name. Leave empty to keep everyone.
SCOPE_LEADERS = []


# ---------------------------------------------------------------------------
# 2. Load and cleanse the Workday file
# ---------------------------------------------------------------------------
def tidy_header(text):
    return re.sub(r"\s+", " ", str(text).replace("'", "").replace("\u2019", "")).strip().lower()


def to_years(value):
    """'3 year(s), 2 month(s), 10 day(s)' becomes 3.19. A plain number is taken as years."""
    if value is None or pd.isna(value):
        return None
    text = str(value).strip().lower()
    try:
        return float(text)
    except ValueError:
        pass
    parts = {unit: re.search(rf"(\d+)\s*{unit}", text) for unit in ("year", "month", "day")}
    if not any(parts.values()):
        return None
    number = lambda unit: float(parts[unit].group(1)) if parts[unit] else 0
    return round(number("year") + number("month") / 12 + number("day") / 365.25, 2)


def whole_number_text(value):
    """Excel sometimes stores 4 as 4.0."""
    if value is None or pd.isna(value):
        return None
    return re.sub(r"\.0+$", "", str(value))


def load_workday(path):
    """Returns (person table with team_id, list of exception rows)."""
    exceptions = []
    raw = pd.read_excel(path, sheet_name=0, dtype=str, header=HEADER_ROW - 1)
    raw.columns = [tidy_header(c) for c in raw.columns]

    wanted = {tidy_header(h): saved for h, saved in HEADERS.items()}
    missing = [h for h in HEADERS if tidy_header(h) not in raw.columns]
    if missing:
        sys.exit(f"Stopped: {path} is missing these headers: {missing}.\n"
                 f"Headers found: {list(raw.columns)}\n"
                 f"Fix the spelling in HEADERS at the top of the script.")

    p = raw[list(wanted)].rename(columns=wanted)
    for col in p.columns:
        p[col] = p[col].str.strip()
    p = p.replace("", pd.NA)

    p["org_level"] = p["org_level"].map(whole_number_text)
    p["direct_reports"] = p["direct_reports"].map(whole_number_text)
    p["email"] = p["email"].str.lower()
    p["length_of_service_years"] = p["length_of_service_years"].map(to_years)
    p["time_in_job_profile_years"] = p["time_in_job_profile_years"].map(to_years)

    gdpr = p["country"].str.lower().isin(GDPR_COUNTRIES).map({True: "Yes", False: "No"})
    p["gdpr_applies"] = gdpr.where(p["country"].notna())
    p = p.drop(columns=["country"])

    blank = p["empid"].isna()
    for _, row in p[blank].iterrows():
        exceptions.append({"empid": "", "worker": row["worker"], "reason": "empty SAM account, row skipped"})
    p = p[~blank]
    repeated = p.duplicated("empid", keep="first")
    for _, row in p[repeated].iterrows():
        exceptions.append({"empid": row["empid"], "worker": row["worker"], "reason": "repeated SAM account, first row kept"})
    p = p[~repeated].reset_index(drop=True)

    # Manager: match the Workers Manager text to a Worker. A name shared by two
    # workers is not matched.
    name_counts = p["worker"].str.lower().value_counts()
    unique_names = set(name_counts[name_counts == 1].index)
    name_to_empid = {n.lower(): e for n, e in zip(p["worker"], p["empid"])
                     if isinstance(n, str) and n.lower() in unique_names}

    def manager_empid(row):
        manager = row["manager"]
        if not isinstance(manager, str):
            return None
        found = name_to_empid.get(manager.lower())
        if found is None:
            reason = ("manager name is shared by more than one worker"
                      if manager.lower() in name_counts.index else "manager name not found in file")
            exceptions.append({"empid": row["empid"], "worker": row["worker"], "reason": f"{reason}: {manager}"})
        return found

    p["manager_empid"] = p.apply(manager_empid, axis=1)

    manager_of = dict(zip(p["empid"], p["manager_empid"]))
    level_of = dict(zip(p["empid"], p["org_level"]))
    is_manager = dict(zip(p["empid"], p["direct_reports"].notna() & (p["direct_reports"] != "0")))

    def chain(empid):
        """The worker, then each manager above them."""
        seen = []
        while empid and empid not in seen:
            seen.append(empid)
            empid = manager_of.get(empid)
        return seen

    if SCOPE_LEADERS:
        scope = {str(s).lower() for s in SCOPE_LEADERS}
        leaders = set(p[p["empid"].str.lower().isin(scope) | p["worker"].str.lower().isin(scope)]["empid"])
        if len(leaders) != len(scope):
            sys.exit(f"Stopped: SCOPE_LEADERS {SCOPE_LEADERS} did not each match exactly one worker.")
        p = p[p["empid"].map(lambda e: bool(leaders & set(chain(e))))].reset_index(drop=True)

    def first_leader(empid, level):
        """First person at this level going up the reporting line (the person counts)."""
        for e in chain(empid):
            if level_of.get(e) == level and (is_manager.get(e) or not LEADER_MUST_BE_MANAGER):
                return e
        return None

    p["team_id"] = p["empid"].map(lambda e: first_leader(e, L4_LEVEL))
    p["l3_leader_id"] = p["empid"].map(lambda e: first_leader(e, L3_LEVEL))
    if p["team_id"].isna().all():
        sys.exit(f"Stopped: nobody in {path} is an L4 leader (organization level from top = '{L4_LEVEL}').")
    for _, row in p[p["team_id"].isna()].iterrows():
        exceptions.append({"empid": row["empid"], "worker": row["worker"],
                           "reason": "no L4 leader at or above this worker; not in any team"})
    return p, exceptions


# ---------------------------------------------------------------------------
# 3. Run
# ---------------------------------------------------------------------------
def main():
    parser = argparse.ArgumentParser(description="Process the Workday file.")
    parser.add_argument("workday_file")
    parser.add_argument("snapshot_month", help="YYYY-MM")
    parser.add_argument("--out", default="output")
    args = parser.parse_args()
    if not re.fullmatch(r"\d{4}-(0[1-9]|1[0-2])", args.snapshot_month):
        sys.exit("Stopped: snapshot_month must look like 2026-12.")

    person, exceptions = load_workday(args.workday_file)
    name_of = dict(zip(person["empid"], person["worker"]))
    person["l4_leader"] = person["team_id"].map(name_of)
    person["l3_leader"] = person["l3_leader_id"].map(name_of)
    person.insert(0, "snapshot_month", args.snapshot_month)

    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    person_file = out / f"person_{args.snapshot_month}.csv"
    exceptions_file = out / f"exceptions_{args.snapshot_month}.csv"
    person.to_csv(person_file, index=False)
    pd.DataFrame(exceptions, columns=["empid", "worker", "reason"]).to_csv(exceptions_file, index=False)

    print(f"{len(person)} workers, {person['team_id'].nunique()} teams -> {person_file}")
    print(f"{len(exceptions)} exception(s) -> {exceptions_file}")


if __name__ == "__main__":
    main()
