# Data contract: Jira (proposed)

## Contract summary

| | |
|---|---|
| Provider | TBD |
| Delivery | API pull |
| Status | Structure not confirmed yet |
| Grain | One row per issue |
| Keys | Not confirmed |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

No columns provided yet.

## Cleansing rules

- None

## How we use it

- Jira-type action items link to Jira issues by key.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| overdue_work_pct | data | open items past ETA or due date / open items assigned to the team (action items, Jira) | RD54 More than 10% of work goes overdue | RD54: value > 10 |

## Quality checks (every load)

- Row count vs. last month.
- No duplicate issue_key.

## Known limitations

- Structure not confirmed.

## Open questions

- Which projects and issue types are in scope?
- Is there an app field?
