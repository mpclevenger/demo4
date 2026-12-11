# Data contract: Action items (action_items.csv)

## Contract summary

| | |
|---|---|
| Provider | TBD |
| Delivery | CSV file, uploaded monthly |
| Grain | One row per action item |
| Keys | ActionItemLink |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### action_items.csv

| Column | As described | Kept |
|---|---|---|
| Type | RPD, Jira, github | Yes |
| ActionItemLink | GITHUB:COMPANY/something/issues/## ; JIRA:AAPI-#### ; RPD:######### | Yes |
| ActionItemTitle |  | Yes |
| Severity | Low, Medium, High | Yes |
| CreatedDate | MM/DD/YYYY | Yes |
| ETA | MM/DD/YYYY | Yes |
| DaysLeft | ### past / # left / 0 | No |
| Assignees | comma separated First Last or AD group | Yes |
| ActionCategory | string | Yes |
| Status | Backlog, Cancelled, Client, Closed, Completed, Deleted, Hold, In Progress, Monitoring, On Hold, Open, Pending, QA, Queued, Read-only, Resolved, Review, To Do, Unassigned, Won't Do, blank | Yes |
| Originating RPD | comma delimited numbers | Yes |
| SBU | string | Yes |
| PostmortemLink | =HYPERLINK("https://...","Postmortem:####") | Yes |
| PostmortemTitle | string | Yes |

## Cleansing rules

- Split ActionItemLink on the first ':' into type and source key.
- Take the postmortem id from the text after ':' in the PostmortemLink hyperlink formula.
- Split Assignees and Originating RPD into one row each.
- Recalculate days past ETA from ETA each snapshot; DaysLeft is not kept.
- Group Status values through STATUS_MAP (open, closed, excluded).

## How we use it

- Assignees map to a team through Workday by name.
- Postmortem id links action items to incidents.
- Jira-type items link to Jira issues; GitHub-type items link to repos.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| overdue_work_pct | data | open items past ETA or due date / open items assigned to the team (action items, Jira) | RD54 More than 10% of work goes overdue | RD54: value > 10 |

## Quality checks (every load)

- Row count vs. last month.
- No duplicate ActionItemLink.
- Count of assignees with no match in Workday.
- Count of Status values not in STATUS_MAP.

## Known limitations

- No app field; items reach a team only through assignees.
- Some assignees are AD groups, which cannot map through HR.

## Open questions

- Which statuses count as open, closed or excluded?
- How should AD-group assignees map to a team?
