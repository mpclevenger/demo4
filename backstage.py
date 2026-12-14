"""Backstage loader: a saved JSON file (array of applications). Fills application, app_service, app_service_app."""
import json

import pandas as pd

from app.db import app_service, app_service_app, application
from app.loaders.common import LoadError, clean, hash_key, insert_rows, note_skipped

# Our column -> field name in the Backstage JSON.
HEADERS = {
    "app_id": "id",
    "owner_email": "owner",
    "sbu": "sbu",
    "category": "category",
    "subcategory": "subcategory",
    "fis_id": "fis_id",
    "status": "status",
    "org_manually_edited": "org_manually_edited",
    "org_hierarchy": "org_hierarchy",
    "services": "applicationServices",
}
# Fields inside each service.
SERVICE_HEADERS = {
    "service_id": "id",
    "owner_email": "owner",
    "primary_repo": "primaryRepo",
}


def _email(value):
    text = clean(value)
    return text.lower() if text else None


def _read_text(path):
    """The file's text. Files saved on Windows often start with a hidden marker (a "BOM"), and
    PowerShell's ">" saves as UTF-16; both are read correctly here."""
    with open(path, "rb") as handle:
        raw = handle.read()
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16")
    return raw.decode("utf-8-sig")


def load(conn, month, paths):
    apps = json.loads(_read_text(paths["backstage"]))
    if not isinstance(apps, list):
        raise LoadError("Backstage file: expected a list of applications at the top of the file.")
    if apps and not any(HEADERS["app_id"] in a for a in apps if isinstance(a, dict)):
        raise LoadError(f"Backstage file: expected field '{HEADERS['app_id']}' was not found in any application.")

    app_rows, service_rows, link_rows = [], {}, []
    without_id = 0
    for item in apps:
        app_id = clean(item.get(HEADERS["app_id"]))
        if app_id is None:
            without_id += 1
            continue
        hierarchy = item.get(HEADERS["org_hierarchy"]) or []
        app = {"app_id": app_id,
               "owner_email": _email(item.get(HEADERS["owner_email"])),
               "sbu": item.get(HEADERS["sbu"]), "category": item.get(HEADERS["category"]),
               "subcategory": item.get(HEADERS["subcategory"]), "fis_id": item.get(HEADERS["fis_id"]),
               "status": item.get(HEADERS["status"]),
               "org_manually_edited": item.get(HEADERS["org_manually_edited"]),
               "org_hierarchy": " > ".join(str(h) for h in hierarchy)}
        app["row_hash"] = hash_key(*[app[k] for k in app])
        app_rows.append(app)

        # A service can sit under several apps: one service row, one link row per app.
        for svc in item.get(HEADERS["services"]) or []:
            service_id = clean(svc.get(SERVICE_HEADERS["service_id"]))
            if service_id is None:
                continue
            link_rows.append({"app_id": app_id, "service_id": service_id})
            service = {"service_id": service_id,
                       "owner_email": _email(svc.get(SERVICE_HEADERS["owner_email"])),
                       "primary_repo": svc.get(SERVICE_HEADERS["primary_repo"])}
            service["row_hash"] = hash_key(service["owner_email"], service["primary_repo"])
            service_rows.setdefault(service_id, service)

    note_skipped(without_id, "because the application has no id")
    # dtype=object keeps values as they are (a numeric fis_id next to an empty one stays "12345", not "12345.0").
    app_count = insert_rows(conn, application, pd.DataFrame(app_rows, dtype=object), month, set())
    insert_rows(conn, app_service, pd.DataFrame(list(service_rows.values()), dtype=object), month, set())
    insert_rows(conn, app_service_app, pd.DataFrame(link_rows, dtype=object), month, set())
    return app_count
