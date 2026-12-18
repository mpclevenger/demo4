"""Pull incidents and their action items from the incident API.

Outputs (in OUT_DIR, stamped with today's date):
  incidents_raw_<date>.jsonl   raw by-id responses, one incident per line
  incident_<date>.csv          one row per incident
  action_item_<date>.csv       one row per action item
"""
import csv
import json
import os
import sys
from datetime import date
from urllib import error, parse, request

# ---- Settings you may need to change -------------------------------------
BASE_URL = "https://<host>"          # no trailing slash
FROM_DATE = "2026-01-01"             # last-modified window start (yyyy-MM-dd)
TO_DATE = date.today().isoformat()   # last-modified window end (inclusive)
FIRST_PAGE = 1                       # change to 0 if the API counts from 0
ROWS_PER_PAGE = 1000
OUT_DIR = "incident_pulls"
# ---------------------------------------------------------------------------

API_KEY = os.environ.get("INCIDENT_API_KEY")
TODAY = date.today().isoformat()


def get(path, params):
    url = f"{BASE_URL}{path}?{parse.urlencode(params)}"
    req = request.Request(url, headers={"X-API-KEY": API_KEY})
    try:
        with request.urlopen(req, timeout=60) as resp:
            return json.load(resp)
    except error.HTTPError as e:
        sys.exit(f"HTTP {e.code} from {url}")
    except error.URLError as e:
        sys.exit(f"Could not reach {url}: {e.reason}")


def pull_incident_list():
    items, page, fetched = [], FIRST_PAGE, 0
    while True:
        r = get("/api/public/incident/incidents", {
            "lastModifiedFromDate": FROM_DATE,
            "lastModifiedToDate": TO_DATE,
            "pageNumber": page,
            "rowsperpage": ROWS_PER_PAGE,
        })
        items += r["items"]
        fetched += 1
        page += 1
        if fetched >= r["pagination"]["totalPages"]:
            break
    total = r["pagination"]["totalRows"]
    if len(items) != total:
        sys.exit(f"Incomplete list: pulled {len(items)} of {total}. "
                 "Check FIRST_PAGE.")
    return items


def write_csv(path, columns, rows):
    with open(path, "w", newline="", encoding="utf-8-sig") as f:
        writer = csv.DictWriter(f, fieldnames=columns)
        writer.writeheader()
        writer.writerows(rows)


def main():
    if not API_KEY:
        sys.exit("Set the INCIDENT_API_KEY environment variable first.")
    os.makedirs(OUT_DIR, exist_ok=True)

    listed = pull_incident_list()
    print(f"{len(listed)} incidents modified {FROM_DATE} to {TO_DATE}")

    incidents, action_items = [], []
    raw_path = os.path.join(OUT_DIR, f"incidents_raw_{TODAY}.jsonl")
    with open(raw_path, "w", encoding="utf-8") as raw:
        for n, item in enumerate(listed, start=1):
            d = get("/api/public/incident/byid", {"id": item["id"]})
            raw.write(json.dumps(d) + "\n")

            incidents.append({
                "incident_id": d.get("id"),
                "title": d.get("title"),
                "sbu": d.get("sbu"),
                "incident_type": item.get("incidentType"),
                "start_datetime": d.get("startDateTime"),
                "critical_or_swe_escalated": d.get("criticalOrSweEscalated"),
                "incident_defcon": d.get("incidentDefcon"),
                "last_modified_on": d.get("lastModifiedOn"),
            })

            for pm in d.get("postmortems") or []:
                for ai in pm.get("actionItems") or []:
                    action_items.append({
                        "incident_id": d.get("id"),
                        "postmortem_id": pm.get("id"),
                        "ticket_or_jira_id": ai.get("ticketOrJiraId"),
                        "type": ai.get("type"),
                        "title": ai.get("title"),
                        "severity": ai.get("severity"),
                        "status": ai.get("status"),
                        "eta": ai.get("eta"),
                        "resolved_date": ai.get("resolvedDate"),
                        "assignee": ai.get("assignee"),
                        "snapshot_date": TODAY,
                    })

            if n % 50 == 0:
                print(f"  {n} of {len(listed)} incidents pulled")

    write_csv(os.path.join(OUT_DIR, f"incident_{TODAY}.csv"),
              list(incidents[0].keys()) if incidents else [], incidents)
    write_csv(os.path.join(OUT_DIR, f"action_item_{TODAY}.csv"),
              list(action_items[0].keys()) if action_items else [], action_items)

    print(f"Done: {len(incidents)} incidents, {len(action_items)} action items "
          f"saved in {OUT_DIR}")


if __name__ == "__main__":
    main()