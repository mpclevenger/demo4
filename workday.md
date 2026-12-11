# Data contract: Workday

## Contract summary

| | |
|---|---|
| Provider | HR (owner TBD) |
| Delivery | Excel file, uploaded to a restricted landing volume; a job processes it on arrival |
| Grain | One row per worker |
| Keys | empid |
| Handling | Worker-level personal data is kept only in the person-to-team map; tenure fields are aggregated to team level |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### Workday file (exact header names to confirm)

| Column | As described | Kept |
|---|---|---|
| empid | on every row; a level 4 person's empid is the team | Yes |
| name |  | Yes |
| email |  | Yes |
| manager name |  | Yes |
| length of time in job | aggregated to team level only | Yes |
| length of time with company | aggregated to team level only | Yes |
| perm vs contractor field | header name not given | Yes |
| level field | shows level 4; header name not given | Yes |
| country |  | Yes |
| other columns | file has more columns ("etc."); not listed yet | No |

## Cleansing rules

- Find each person's manager_empid from the manager's own row.
- Walk the reporting line to the first person at level 4; that person's empid is the team_id.
- Lowercase emails before matching.
- Flag duplicate manager names and people who do not reach a level 4 leader.

## How we use it

- Defines the assessment unit: team = L4 leader.
- Maps people from every other source to a team: Backstage owners and GHES authors by email, action item assignees by name, change and vulnerability L4 leaders by person.
- Team measures: headcount, tenure, contractors, location.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| eu_members_with_non_eu_manager | data | team has >= 1 EU-based member whose manager's country is outside the EU (Workday) | RD12 EU team members managed from outside the EU | RD12: value == True |
| avg_team_size_incl_contractors | data | average direct reports per manager in the L4 org, contractors included (Workday) | RD20 Average team size (inclusive of consultants) | RD20: TBD |
| avg_team_size_employees | data | average direct reports per manager in the L4 org, employees only (Workday) | RD33 Average team size | RD33: TBD |
| eu_member_pct | data | team members with country in EU list / headcount (Workday) | RD34 Team members based in the EU | RD34: TBD |
| tenure_10y_plus_pct | data | team members with time with company >= 10 years / headcount (Workday) | RD37 Long-tenured team members | RD37: TBD |
| new_in_role_pct | data | team members with time in job < 2 years / headcount (Workday) | RD38 New to current role | RD38: TBD |
| new_to_firm_count | data | team members with time with company < 1 year (Workday) | RD56 New to the firm within the past year | RD56: TBD |
| headcount | data | headcount of the L4 org, contractors included (Workday) | RD60 Large organization; RD61 Small organization | RD60: value >= 50; RD61: value <= 30 |
| contractor_pct | data | contractors / headcount (Workday) | RD64 Contingent staff dependencies | RD64: TBD |

Workday also supplies the headcount and team mapping behind commit_author_pct and contributing_teams (see the GHES page).

## Quality checks (every load)

- Row count vs. last month.
- No duplicate empid.
- Count of people with no level 4 leader above them.
- Count of duplicate manager names.

## Known limitations

- Small teams can make individual people identifiable in team measures.

## Open questions

- Data governance: OK to keep a person-to-team map each month? Keep or delete the raw file after processing?
- Full header list, to confirm exact column names.
