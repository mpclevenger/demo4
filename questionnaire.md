# Data contract: Questionnaire answers

## Contract summary

| | |
|---|---|
| Provider | Each team (L4) |
| Delivery | Questionnaire responses |
| Grain | One answer per team per scoring item |
| Keys | Not defined yet |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

No columns provided yet.

## Cleansing rules

- Answers are stored with value_source = questionnaire.
- A missing answer is recorded as missing, not false.

## How we use it

- Scores every item whose assess_with is question.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| confidential_data_access | question |  | RD01 Access to confidential data | RD01:  |
| employee_personal_data_access | question |  | RD02 Access to employee personal data | RD02:  |
| third_party_personal_data_access | question |  | RD03 Access to third party personal data | RD03:  |
| desktop_admin_rights | question |  | RD04 Administrative rights on desktops | RD04:  |
| nonprod_deploy_access | question |  | RD05 Ability to deploy to shared non-production servers | RD05:  |
| eu_client_pct | question |  | RD08 Clients based in the EU | RD08:  |
| hosting_architecture_diversity | question |  | RD11 Diversity of running process types | RD11:  |
| consistent_tooling | question |  | RD16 No agreed and consistent set of tooling | RD16:  |
| performance_data_access | question |  | RD22 Broad access to performance data | RD22:  |
| release_automation | question |  | RD23 Manual release process | RD23:  |
| release_regions | question |  | RD24 Multi-region releases | RD24:  |
| vendor_resources | question |  | RD26 Vendors contribute resources | RD26:  |
| vendor_datasets_services | question |  | RD27 Vendor data sets or services required | RD27:  |
| vendors_relied_on | question |  | RD31 Reliance on third parties or vendors | RD31:  |
| regulated_scope | question |  | RD35 Regulated activities or products | RD35:  |
| junior_pct | question |  | RD36 Junior team members | RD36:  |
| internal_dependencies | question |  | RD42 Reliance on internal teams, applications or services | RD42:  |
| internal_agents_relied_on | question |  | RD43 Reliance on internally developed agents; RD47 Reliance on internally developed agents (count above zero) | RD43: ; RD47:  |
| dataset_variability | question |  | RD45 Dataset volume varies with external factors | RD45:  |
| client_facing_pct | question |  | RD46 Client facing team members | RD46:  |
| outputs_affect_clients | question |  | RD48 Outputs directly affect clients | RD48:  |
| dependent_teams | question |  | RD49 Other teams rely on our deliveries | RD49:  |
| financial_data_access | question |  | RD50 Access to sensitive company financial data | RD50:  |
| singular_vendor_dependencies | question |  | RD51 Singular vendor dependencies | RD51:  |
| delivery_diversity | question |  | RD52 Diverse, non-standard deliveries | RD52:  |
| adequately_staffed | question |  | RD53 Not adequately staffed | RD53:  |
| prioritization_maturity | question |  | RD55 Immature prioritization process | RD55:  |
| realtime_streaming | question |  | RD57 Real-time or streaming products | RD57:  |
| trading_activities | question |  | RD58 Trading activities | RD58:  |
| client_provided_datasets | question |  | RD59 Relies on client-provided datasets | RD59:  |
| immature_apps_pct | question |  | RD62 Immature applications or services | RD62:  |
| multi_location_data | question |  | RD67 Data stored or processed in multiple locations | RD67:  |

## Quality checks (every load)

- Count of teams with incomplete answers.

## Known limitations

- None

## Open questions

- None
