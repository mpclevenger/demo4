"""Database tables. This file is the single definition of what the app stores.

Each line below is one table: its name, then its columns as "name:type".
A "*" after the type marks a key column. Types: s text, i whole number,
f decimal, b true/false, t date and time, d date.

Every table carries snapshot_month ("YYYY-MM") so months can be compared.
The database is a file by default (data/risk.db). When DATABASE_URL is set (the hosting platform
sets it for a linked Postgres database) that database is used instead.
"""
import os

from sqlalchemy import (BigInteger, Boolean, Column, Date, DateTime, Float, Integer,
                        MetaData, String, Table, Text, create_engine, inspect, text)

def database_address(address):
    """Hosting platforms hand out the address as "postgres://..." or "postgresql://...". Name the database
    driver this app installs (psycopg2, see requirements.txt) so the right one is always used."""
    for prefix in ("postgres://", "postgresql://"):
        if address.startswith(prefix):
            return "postgresql+psycopg2://" + address[len(prefix):]
    return address


DATABASE_URL = database_address(os.environ.get("DATABASE_URL", "sqlite:///data/risk.db"))

metadata = MetaData()
_TYPES = {"s": Text, "i": Integer, "I": BigInteger, "f": Float, "b": Boolean, "t": DateTime, "d": Date}


def _table(name, *cols):
    columns = []
    for col in cols:
        col_name, col_type = col.split(":")
        key = col_type.endswith("*")
        sql_type = _TYPES[col_type.rstrip("*")]
        columns.append(Column(col_name, sql_type, primary_key=key))
    return Table(name, metadata, *columns)


M = "snapshot_month:s*"

# --- Bookkeeping -------------------------------------------------------------
snapshot = _table("snapshot", M, "driver_config_version:s", "loaded_at:t")
source_load = Table(
    "source_load", metadata,
    Column("id", Integer, primary_key=True, autoincrement=True),
    Column("source", String(255)), Column("snapshot_month", String(7)),
    Column("file_names", Text), Column("row_count", Integer),
    Column("status", String(20)),          # ok | failed
    Column("message", Text), Column("loaded_at", DateTime))

# --- People and teams (Workday) ---------------------------------------------
person = _table("person", "empid:s*", M, "name:s", "email:s", "manager_name:s", "manager_empid:s",
                "worker_type:s", "level:s", "country:s", "time_in_job_years:f",
                "time_with_company_years:f", "team_id:s")
team = _table("team", "team_id:s*", M, "l4_leader:s", "l3_leader:s", "l3_leader_id:s")

# --- Applications (Backstage) -----------------------------------------------
application = _table("application", "app_id:s*", M, "team_id:s", "owner_email:s", "sbu:s", "category:s",
                     "subcategory:s", "fis_id:s", "status:s", "org_manually_edited:b",
                     "org_hierarchy:s", "team_source:s", "row_hash:s")
app_service = _table("app_service", "service_id:s*", M, "team_id:s", "owner_email:s", "primary_repo:s",
                     "row_hash:s")
app_service_app = _table("app_service_app", "app_id:s*", "service_id:s*", M)

# --- GitHub Enterprise Server ------------------------------------------------
ghes_repo = _table("ghes_repo", "repo:s*", M, "team_id:s", "owner_email:s", "org:s", "visibility:s",
                   "archived:b", "fork:b", "default_branch:s", "created_at:t", "pushed_at:t", "size_kb:i")
ghes_repo_language = _table("ghes_repo_language", "repo:s*", "language:s*", M, "bytes:I")
ghes_commit = _table("ghes_commit", "repo:s*", "sha:s*", M, "author_login:s", "author_email:s",
                     "author_date:t", "committer_login:s", "is_merge:b", "ai_markers:s")
ghes_repo_dependency = _table("ghes_repo_dependency", "repo:s*", "package_name:s*", "version:s*", M,
                              "ecosystem:s", "purl:s")

# --- IT disaster recovery ----------------------------------------------------
itdr_inventory = _table("itdr_inventory", "ref_no:s*", M, "app_id:s", "application_name:s",
                        "business_product_area:s", "recovery_tier:i")
itdr_test = _table("itdr_test", "rpd_no:s*", M, "ref_no:s", "manual_tagging:s", "title:s", "type:s",
                   "author:s", "category:s", "severity:s", "assignee:s", "status:s", "priority:s",
                   "created_date:t", "updated_date:t")

# --- Vulnerabilities ---------------------------------------------------------
vulnerability = _table(
    "vulnerability", "vuln_key:s*", M, "team_id:s", "datekey:d", "datasource:s", "account_id:s", "asset_id:s",
    "vulns_asset_name:s", "asset_name:s", "cve_name:s", "cve_severity:s", "cve_published:t",
    "has_exploit:b", "has_cisa_kev_exploit:b", "epss_severity:s", "epss:f", "epss_percentile:f",
    "first_detected:t", "last_detected:t", "publish_timestamp:t", "resolved_at:t", "compliant:b",
    "compliance_due_date:d", "remediation:s", "location_path:s", "component:s", "version:s",
    "fixed_version:s", "detection_method:s", "subscription_name:s", "patch_type:s", "l2org:s",
    "l3org:s", "l4org:s", "l5org:s", "sbu:s", "department:s", "external_exposure:b",
    "responsibility_group:s", "end_of_life:b", "end_of_life_timestamp:t", "operating_system:s",
    "operating_system_distribution:s", "container_registry:s", "container_repository:s",
    "remediation_compliance_status:s", "score:f", "risk_score:f",
    "file_modification_time:t", "source_file:s")

# --- Changes -----------------------------------------------------------------
change = _table("change", "change_key:s*", M, "team_id:s", "change_type:s", "change_rpd:s", "title:s",
                "platform:s", "date_utc:t", "owner:s", "department:s", "l3_leader:s", "l4_leader:s")

# --- Incidents and action items ---------------------------------------------
incident = _table("incident", "incident_key:s*", M, "incident_title:s", "started_as:s", "created_utc:t",
                  "defcon_level:i", "defcon_label:s", "sbu:s", "originating_rpd:s",
                  "postmortems_title:s", "postmortems_links:s")
incident_postmortem = _table("incident_postmortem", "incident_key:s*", "postmortem_id:s*", M)
postmortem = _table("postmortem", "postmortem_id:s*", M, "title:s", "link:s")
action_item = _table("action_item", "action_item_link:s*", M, "item_type:s", "source_key:s", "title:s",
                     "severity:s", "created_date:d", "eta:d", "assignees:s", "category:s",
                     "status_raw:s", "originating_rpd:s", "sbu:s", "postmortem_id:s",
                     "postmortem_title:s", "repo:s")
action_item_assignee = _table("action_item_assignee", "action_item_link:s*", "assignee:s*", M,
                              "assignee_type:s", "empid:s", "team_id:s")
action_item_rpd = _table("action_item_rpd", "action_item_link:s*", "rpd:s*", M)

# --- Assessment --------------------------------------------------------------
# One saved answer per team, per question, per month.
questionnaire_answer = _table("questionnaire_answer", "team_id:s*", "metric:s*", M, "value:s",
                              "answered_at:t")
# One value per team, per metric, per month. value_source is "question" or "data".
metric_value = _table("metric_value", "team_id:s*", "metric:s*", M, "value:s", "value_source:s")
# One result per team, per driver, per month. status is triggered | not_triggered | not_scored.
driver_result = _table("driver_result", "team_id:s*", "driver_id:s*", M, "status:s", "metric:s",
                       "value:s")
# One rating per team, per risk, per month. rating is high | medium | low | not_rated.
risk_result = _table("risk_result", "team_id:s*", "risk_id:s*", M, "rating:s", "triggered:i", "scored:i")

engine = create_engine(DATABASE_URL, future=True)


def init_db():
    """Create any tables that do not exist yet."""
    if DATABASE_URL.startswith("sqlite:///"):
        folder = os.path.dirname(DATABASE_URL.replace("sqlite:///", ""))
        if folder:
            os.makedirs(folder, exist_ok=True)
    metadata.create_all(engine)
    _add_missing_columns()


def _add_missing_columns():
    """When a column is added to a table in this file, add it to a database that already exists.
    Existing rows keep their data; the new column starts empty until the source is loaded again."""
    existing_tables = inspect(engine)
    with engine.begin() as conn:
        for table in metadata.sorted_tables:
            in_database = {column["name"] for column in existing_tables.get_columns(table.name)}
            for column in table.columns:
                if column.name not in in_database:
                    column_type = column.type.compile(engine.dialect)
                    conn.execute(text(f'ALTER TABLE "{table.name}" ADD COLUMN "{column.name}" {column_type}'))


def get_conn():
    """Open a database connection. Use as: with get_conn() as conn: ..."""
    return engine.begin()
