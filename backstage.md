# Data contract: Backstage

## Contract summary

| | |
|---|---|
| Provider | Backstage team (owner TBD) |
| Delivery | API pull, by-query endpoint (exact endpoint TBD) |
| Format | JSON: one object per application, with applicationServices nested |
| Grain | One row per application; one row per application service |
| Keys | id (application); id (application service) |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### Application (one object per application)

| Column | As described | Kept |
|---|---|---|
| id |  | Yes |
| name |  | No |
| description |  | No |
| owner | email address | Yes |
| sbu |  | Yes |
| category |  | Yes |
| subcategory |  | Yes |
| fis_id |  | Yes |
| notes |  | No |
| status | "confirmed" (could also be "proposed" or others) | Yes |
| applicationServices | array; see below | Yes |
| org_manually_edited | true/false | Yes |
| org_hierarchy | array: Tech, Tech Sub Level, Tech Sub Sub Level | Yes |

### applicationServices (nested in each application)

| Column | As described | Kept |
|---|---|---|
| id |  | Yes |
| name |  | No |
| description |  | No |
| primaryRepo |  | Yes |
| owner | email address | Yes |

## Cleansing rules

- Flatten applicationServices into APP_SERVICE, and record each app-to-service link in APP_SERVICE_APP (a service can belong to several apps).
- Split org_hierarchy into levels; keep it as a cross-check only.
- Lowercase owner emails before matching to Workday.
- Hash each row (row_hash) so month-over-month changes can be found without diffing every field.

## How we use it

- Application and app service inventory for the assessment.
- Application team = owner email, matched to PERSON, rolled up to the L4 leader.
- primaryRepo links app services to GHES repos.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| app_services_owned | data | count of app services the team owns (Backstage service owner -> PERSON -> team) | RD17 Large number of running processes; RD19 Large number of running processes (duplicate of RD17); RD32 Small number of running processes | RD17: value >= 20; RD19: value >= 20; RD32: value < 20 |

## Quality checks (every load)

- Row count per load vs. last month.
- No duplicate application or service ids.
- Count of owner emails with no match in Workday (unmapped apps).
- Count of primaryRepo values with no matching GHES repo.

## Known limitations

- No data classification, SOX scope or technical owner fields.
- App services have no type field, only a count.

## Open questions

- Which statuses are in scope (confirmed only, or proposed too)?
- Request to the Backstage team: add a data category field to applications.
- Can one repo serve more than one app service?
