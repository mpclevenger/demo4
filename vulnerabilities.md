# Data contract: Vulnerabilities

## Contract summary

| | |
|---|---|
| Provider | Existing Databricks dataset (owner TBD) |
| Delivery | Databricks table; daily datekey |
| Coverage | Open vulnerabilities across all asset categories (.io, VMs, containers, OS, non-OS, on-prem) |
| Grain | One row per vulnerability per asset per datekey |
| Keys | No id column (to decide) |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### Vulnerability table

| Column | As described | Kept |
|---|---|---|
| datekey | e.g. 20261210 | Yes |
| datasource | e.g. co.io | Yes |
| account_id | null in the rows pulled | No |
| asset_id | looks like a GUID | Yes |
| vulns_asset_name | e.g. shortname-metrics | Yes |
| asset_name | sbom-api.co.io/short-name/shortname-metrics@<8 char string> | Yes |
| cve_name |  | Yes |
| cve_severity |  | Yes |
| cve_published |  | Yes |
| has_exploit |  | Yes |
| has_cisa_kev_exploit |  | Yes |
| exploitation_proababilty_severity_epss |  | Yes |
| exploitation_proababilty_epss |  | Yes |
| exploitation_proababilty_percentile_epss |  | Yes |
| first_detected |  | Yes |
| last_detected |  | Yes |
| publish_timestamp |  | Yes |
| resolved_at |  | Yes |
| complaint |  | Yes |
| compliance_due_date |  | Yes |
| remediation |  | Yes |
| location_path |  | Yes |
| component | e.g. libk5crypto, AspNetCore runtimes | Yes |
| version |  | Yes |
| fixed_version |  | Yes |
| detection_method | package or library | Yes |
| subscription_name | e.g. co.io | Yes |
| patch_type | e.g. stakeholder | Yes |
| l2org |  | Yes |
| l3org | L3 leader | Yes |
| l4org | L4 leader | Yes |
| l5org |  | Yes |
| sbu |  | Yes |
| department |  | Yes |
| external_exposure | T/F | Yes |
| responsibilitiy_group | e.g. Stakeholder | Yes |
| end_of_life | T/F | Yes |
| end_of_life_timestamp |  | Yes |
| operating_system |  | Yes |
| operating_system_distribution |  | Yes |
| container_registry | n/a | No |
| container_repository | n/a | No |
| remediation_compliance_status | Detected within SLO / Non-compliant (beyond SLO) | Yes |
| score | float | Yes |
| risk_score | float | Yes |
| file_modification_time | YYYY-MM-DDTHH:MM:SS.000Z | Yes |
| source_file | path\name.csv | Yes |

## Cleansing rules

- snapshot_month takes the last datekey of each month.
- Rename typo columns (exploitation_proababilty_* to epss_*, responsibilitiy_group to responsibility_group).
- Convert T/F fields to true/false.
- Keep remediation_compliance_status values as they appear.

## How we use it

- Team = l4org (the L4 leader), matched to the TEAM table.
- Asset-level measures: on-prem share, end of life, outdated components, internet exposure.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| onprem_asset_pct | data | team's on-prem assets / team's assets (vulnerabilities, by l4org) | RD09; RD28 On-premise hosting | RD09: TBD; RD28: TBD |
| has_onprem_assets | data | team has >= 1 on-prem asset (vulnerabilities, by l4org) | RD14 On-premise or hybrid hosting | RD14: value == True |
| eol_asset_pct | data | team's assets with end_of_life = true or end_of_life_timestamp <= month end + 12 months / team's assets (vulnerabilities) | RD18 Large percentage of systems at or near end of life | RD18: value > 20 |
| outdated_component_count | data | distinct outdated components (fixed_version present) on the team's assets (vulnerabilities) | RD65 End of life software dependencies | RD65: value > 1 |
| has_internet_exposed_assets | data | team has >= 1 asset with external_exposure = true (vulnerabilities) | RD66 Internet-accessible applications or services | RD66: value == True |

hosting_architecture_diversity (RD11) could also use distinct operating systems as a data option; it is assessed with the question today.

## Quality checks (every load)

- Row count and distinct assets vs. last month.
- No duplicate vuln_key within a snapshot.
- Count of l4org values with no matching team.

## Known limitations

- Only assets with an open vulnerability appear, so asset-based measures are a lower bound.
- No environment field (production vs. non-production).

## Open questions

- There is no id column. Is there one, or which columns together identify one finding?
- Which datasource or asset category values mean on-prem?
- Is the column 'complaint' meant to be 'compliant'?
- Does the short name in asset_name match a Backstage app or service id?
