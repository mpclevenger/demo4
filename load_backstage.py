# Databricks notebook source
# MAGIC %md
# MAGIC # Load Backstage JSON into snapshot tables
# MAGIC Reads one Backstage pull (JSON file in a Volume) and writes three tables, each stamped with `snapshot_month`:
# MAGIC - `backstage_application` – one row per application
# MAGIC - `backstage_app_service` – one row per application service
# MAGIC - `backstage_app_service_app` – which services belong to which application
# MAGIC
# MAGIC Re-running for the same month replaces that month's rows only. Other months are never touched.

# COMMAND ----------

import datetime
dbutils.widgets.text("json_path", "/Volumes/<catalog>/<schema>/<volume>/backstage_YYYYMMDD_HHMMSS.json", "JSON file path")
dbutils.widgets.text("catalog", "<catalog>", "Catalog")
dbutils.widgets.text("schema", "<schema>", "Schema")
dbutils.widgets.text("snapshot_month", datetime.date.today().replace(day=1).isoformat(), "Snapshot month (YYYY-MM-01)")

# COMMAND ----------

import hashlib, json

def row_hash(d):
    return hashlib.sha256(json.dumps(d, sort_keys=True, default=str).encode()).hexdigest()

def lower(v):
    return v.strip().lower() if isinstance(v, str) else v

def flatten(records, snapshot_month):
    """Returns (applications, services, links) as lists of dicts."""
    apps, services, links = [], {}, []
    for a in records:
        org = a.get("org_hierarchy") or []
        app = {
            "app_id": str(a.get("id")),
            "name": a.get("name"),
            "description": a.get("description"),
            "owner_email": lower(a.get("owner")),
            "sbu": a.get("sbu"),
            "category": a.get("category"),
            "subcategory": a.get("subcategory"),
            "fis_id": a.get("fis_id"),
            "notes": a.get("notes"),
            "status": a.get("status"),
            "org_manually_edited": a.get("org_manually_edited"),
            "org_hierarchy": org,
            "org_level_1": org[0] if len(org) > 0 else None,
            "org_level_2": org[1] if len(org) > 1 else None,
            "org_level_3": org[2] if len(org) > 2 else None,
        }
        app["row_hash"] = row_hash(app)
        app["snapshot_month"] = snapshot_month
        apps.append(app)

        for s in a.get("applicationServices") or []:
            svc = {
                "service_id": str(s.get("id")),
                "name": s.get("name"),
                "description": s.get("description"),
                "owner_email": lower(s.get("owner")),
                "primary_repo": s.get("primaryRepo"),
            }
            svc["row_hash"] = row_hash(svc)
            svc["snapshot_month"] = snapshot_month
            services.setdefault(svc["service_id"], svc)  # a service can sit under several apps
            links.append({"app_id": app["app_id"], "service_id": svc["service_id"], "snapshot_month": snapshot_month})
    return apps, list(services.values()), links

# COMMAND ----------

json_path = dbutils.widgets.get("json_path")
target = f'{dbutils.widgets.get("catalog")}.{dbutils.widgets.get("schema")}'
snapshot_month = datetime.date.fromisoformat(dbutils.widgets.get("snapshot_month"))

with open(json_path, encoding="utf-8-sig") as f:
    data = json.load(f)
if isinstance(data, dict):  # tolerate {"items": [...]} or PowerShell's {"value": [...]}
    data = data.get("items") or data.get("value") or []

apps, services, links = flatten(data, snapshot_month)
print(f"Read {len(apps)} applications, {len(services)} services, {len(links)} app-service links")

# COMMAND ----------

from pyspark.sql.types import StructType, StructField, StringType, BooleanType, DateType, ArrayType

S = StringType()
schemas = {
    "backstage_application": StructType([
        StructField("app_id", S), StructField("snapshot_month", DateType()),
        StructField("name", S), StructField("description", S), StructField("owner_email", S),
        StructField("sbu", S), StructField("category", S), StructField("subcategory", S),
        StructField("fis_id", S), StructField("notes", S), StructField("status", S),
        StructField("org_manually_edited", BooleanType()), StructField("org_hierarchy", ArrayType(S)),
        StructField("org_level_1", S), StructField("org_level_2", S), StructField("org_level_3", S),
        StructField("row_hash", S)]),
    "backstage_app_service": StructType([
        StructField("service_id", S), StructField("snapshot_month", DateType()),
        StructField("name", S), StructField("description", S), StructField("owner_email", S),
        StructField("primary_repo", S), StructField("row_hash", S)]),
    "backstage_app_service_app": StructType([
        StructField("app_id", S), StructField("service_id", S), StructField("snapshot_month", DateType())]),
}
rows = {"backstage_application": apps, "backstage_app_service": services, "backstage_app_service_app": links}

for table, schema in schemas.items():
    name = f"{target}.{table}"
    df = spark.createDataFrame([{f.name: r.get(f.name) for f in schema} for r in rows[table]], schema)
    if spark.catalog.tableExists(name):
        df.write.mode("overwrite").option("replaceWhere", f"snapshot_month = '{snapshot_month}'").saveAsTable(name)
    else:
        df.write.saveAsTable(name)
    print(f"{name}: wrote {df.count()} rows for {snapshot_month}")

# COMMAND ----------

# MAGIC %md
# MAGIC ## Checks: row count vs. last month, duplicate ids

# COMMAND ----------

for table, key in [("backstage_application", "app_id"), ("backstage_app_service", "service_id")]:
    display(spark.sql(f"""
        SELECT snapshot_month, COUNT(*) AS row_count, COUNT(*) - COUNT(DISTINCT {key}) AS duplicate_ids
        FROM {target}.{table} GROUP BY snapshot_month ORDER BY snapshot_month DESC LIMIT 2"""))
