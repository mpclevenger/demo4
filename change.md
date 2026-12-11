# Data contract: Change file

## Contract summary

| | |
|---|---|
| Provider | TBD |
| Delivery | Excel file, uploaded monthly |
| Grain | One row per change |
| Keys | No id column (to decide) |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### Change file

| Column | As described | Kept |
|---|---|---|
| change type | Did not use any change control / TCC used / Used other change control / RPD | Yes |
| Change RPD | null or RPD:######### | Yes |
| Title/Change | string | Yes |
| Platform | co.io, blanks, vmware, etc. | Yes |
| Date (UTC) | MM/DD/YYYY HH:MM:SS PM | Yes |
| Owner/Author | First Last or group name | Yes |
| Department | matches the HR file | Yes |
| L3 Leader | matches a person | Yes |
| L4 Leader | matches a person | Yes |
| Link State | not useful | No |

## Cleansing rules

- Strip the RPD: prefix from Change RPD; null stays null.
- Parse Date (UTC) from MM/DD/YYYY HH:MM:SS PM.
- Blank Platform becomes 'unknown'.
- Flag whether Owner/Author is a person or a group.
- Keep change type values as they appear.

## How we use it

- Team = L4 Leader, matched to the TEAM table by person.
- Change volume and use of change control per team.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| team_has_production_changes | data | team has >= 1 change in the month (change file, by l4_leader) | RD06 Ability to deploy to production servers | RD06: value == True |
| changes_per_month | data | changes in the month (change file, by l4_leader) | RD13 High frequency of change | RD13: TBD |
| no_change_control_pct | data | changes with change_type = "Did not use any change control" / team's changes in the month (change file) | RD15 Immature change process | RD15: TBD |

## Quality checks (every load)

- Row count vs. last month.
- No duplicate change_key.
- Count of L4 leaders with no matching team.

## Known limitations

- No change id, so duplicates are found by hash only.
- Platform is not an application, so changes do not link to apps.

## Open questions

- Does the change file cover production changes only (needed for RD06)?
- There is no id column. Is there one, or which columns together identify one change?
