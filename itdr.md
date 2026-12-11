# Data contract: IT disaster recovery (applist.csv, Disasterrecoveryexercise.xlsx)

## Contract summary

| | |
|---|---|
| Provider | TBD (to move into the Backstage data later) |
| Delivery | applist.csv (inventory) and Disasterrecoveryexercise.xlsx (exercises), uploaded monthly |
| Grain | One row per application (inventory); one row per exercise (tests) |
| Keys | ref # (applist.csv); RPD # (Disasterrecoveryexercise.xlsx) |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### applist.csv

| Column | As described | Kept |
|---|---|---|
| ref # |  | Yes |
| application name |  | Yes |
| business product area |  | Yes |
| recovery tier |  | Yes |

### Disasterrecoveryexercise.xlsx

| Column | As described | Kept |
|---|---|---|
| rpd link | hyperlinked number | No |
| RPD # |  | Yes |
| Updated Date |  | Yes |
| Created Date | Nov 22, 2026 10:15 PM | Yes |
| Type | ER, Incident | Yes |
| Author | First Last | Yes |
| Title | string; fuzzy match on app names | Yes |
| Category | comma delimited | Yes |
| severity | low, medium, high | Yes |
| assignee | comma delimited First Last, or group name | Yes |
| status | pending, resolved, Testing Complete, Hold | Yes |
| Priority | None, Medium | Yes |
| ManualTagging | corrected app name that ties to the app list file | Yes |

## Cleansing rules

- Match application name to Backstage applications.
- Link exercises to the inventory through ManualTagging; fuzzy title matching only as a flagged fallback.
- Parse Created Date from 'Nov 22, 2026 10:15 PM'.

## How we use it

- Recovery tier per application.
- DR exercise history per application.

## Metrics and risk drivers

No scoring item uses this source yet.

No scoring item uses ITDR data yet.

## Quality checks (every load)

- Row counts vs. last month.
- Count of applications with no Backstage match.
- Count of exercises with no ManualTagging match.

## Known limitations

- No Backstage id in the inventory; the link depends on name matching.

## Open questions

- Can one exercise cover several apps?
- Do Type = Incident rows count as DR tests, or only ER?
