# Risk driver measurability

Calculations are per team (L4 leader) per snapshot month. Drivers assessed with a question have no calculation until a data source exists.

| RD | Driver | Scored by | Assessed with | Rule | Calculation (per team, per month) | Source |
|---|---|---|---|---|---|---|
| RD01 | Access to confidential data | confidential_data_access | question | value == True |  |  |
| RD02 | Access to employee personal data | employee_personal_data_access | question | value == True |  |  |
| RD03 | Access to third party personal data | third_party_personal_data_access | question | value == True |  |  |
| RD04 | Administrative rights on desktops | desktop_admin_rights | question | value == True |  |  |
| RD05 | Ability to deploy to shared non-production servers | nonprod_deploy_access | question | value == True |  |  |
| RD06 | Ability to deploy to production servers | team_has_production_changes | data | value == True | Team has ≥ 1 change in the month | Change file (if production only) |
| RD07 | Agent development | uses_agent_frameworks | data | value == True | Team has ≥ 1 repo using an agent framework | GHES dependencies |
| RD08 | Clients based in the EU | eu_client_pct | question | TBD |  |  |
| RD09 |  | onprem_asset_pct | data | TBD | Team on-prem assets ÷ team assets | Vulnerabilities |
| RD10 | Team members capable of scripting | commit_author_pct | data | TBD | Team members who authored commits ÷ headcount | GHES commits, Workday |
| RD11 | Diversity of running process types | hosting_architecture_diversity | question | value != 'Minimal diversity' |  |  |
| RD12 | EU team members managed from outside the EU | eu_members_with_non_eu_manager | data | value == True | Team has ≥ 1 EU member with a non-EU manager | Workday |
| RD13 | High frequency of change | changes_per_month | data | TBD | Changes in the month | Change file |
| RD14 | On-premise or hybrid hosting | has_onprem_assets | data | value == True | Team has ≥ 1 on-prem asset | Vulnerabilities |
| RD15 | Immature change process | no_change_control_pct | data | TBD | "Did not use any change control" changes ÷ team changes | Change file |
| RD16 | No agreed and consistent set of tooling | consistent_tooling | question | value == False |  |  |
| RD17 | Large number of running processes | app_services_owned | data | value >= 20 | App services the team owns | Backstage |
| RD18 | Large percentage of systems at or near end of life | eol_asset_pct | data | value > 20 | Team assets EOL or within 12 months ÷ team assets | Vulnerabilities |
| RD19 | Large number of running processes (duplicate of RD17) | app_services_owned | data | value >= 20 | App services the team owns | Backstage |
| RD20 | Average team size (inclusive of consultants) | avg_team_size_incl_contractors | data | TBD | Average direct reports per manager, contractors included | Workday |
| RD21 | Legacy languages in codebase | legacy_language_pct | data | value >= 30 | Legacy-language bytes ÷ all bytes in team repos | GHES languages |
| RD22 | Broad access to performance data | performance_data_access | question | value == 'Broad' |  |  |
| RD23 | Manual release process | release_automation | question | value in ['Manual', 'Semi-Automated'] |  |  |
| RD24 | Multi-region releases | release_regions | question | value > 1 |  |  |
| RD25 | Multiple teams contribute to deliverables | contributing_teams | data | value > 1 | Distinct teams of commit authors on team repos | GHES commits, Workday |
| RD26 | Vendors contribute resources | vendor_resources | question | value > 0 |  |  |
| RD27 | Vendor data sets or services required | vendor_datasets_services | question | value > 0 |  |  |
| RD28 | On-premise hosting | onprem_asset_pct | data | TBD | Team on-prem assets ÷ team assets | Vulnerabilities |
| RD31 | Reliance on third parties or vendors | vendors_relied_on | question | value > 0 |  |  |
| RD32 | Small number of running processes | app_services_owned | data | value < 20 | App services the team owns | Backstage |
| RD33 | Average team size | avg_team_size_employees | data | TBD | Average direct reports per manager, employees only | Workday |
| RD34 | Team members based in the EU | eu_member_pct | data | TBD | EU-based members ÷ headcount | Workday |
| RD35 | Regulated activities or products | regulated_scope | question | value == True |  |  |
| RD36 | Junior team members | junior_pct | question | value > 30 |  |  |
| RD37 | Long-tenured team members | tenure_10y_plus_pct | data | TBD | Members with ≥ 10 years at company ÷ headcount | Workday |
| RD38 | New to current role | new_in_role_pct | data | TBD | Members with < 2 years in job ÷ headcount | Workday |
| RD39 | AI tool use in day-to-day work | ai_marked_commit_pct | data | TBD | Team members' commits with an AI marker ÷ their commits | GHES commits |
| RD42 | Reliance on internal teams, applications or services | internal_dependencies | question | TBD |  |  |
| RD43 | Reliance on internally developed agents | internal_agents_relied_on | question | TBD |  |  |
| RD45 | Dataset volume varies with external factors | dataset_variability | question | value != 'No variation' |  |  |
| RD46 | Client facing team members | client_facing_pct | question | value > 0 |  |  |
| RD47 | Reliance on internally developed agents (count above zero) | internal_agents_relied_on | question | value > 0 |  |  |
| RD48 | Outputs directly affect clients | outputs_affect_clients | question | value == True |  |  |
| RD49 | Other teams rely on our deliveries | dependent_teams | question | value > 0 |  |  |
| RD50 | Access to sensitive company financial data | financial_data_access | question | value == True |  |  |
| RD51 | Singular vendor dependencies | singular_vendor_dependencies | question | value > 0 |  |  |
| RD52 | Diverse, non-standard deliveries | delivery_diversity | question | TBD |  |  |
| RD53 | Not adequately staffed | adequately_staffed | question | TBD |  |  |
| RD54 | More than 10% of work goes overdue | overdue_work_pct | data | value > 10 | Open items past ETA or due date ÷ open items | Action items, Jira |
| RD55 | Immature prioritization process | prioritization_maturity | question | TBD |  |  |
| RD56 | New to the firm within the past year | new_to_firm_count | data | TBD | Members with < 1 year at company | Workday |
| RD57 | Real-time or streaming products | realtime_streaming | question | value == True |  |  |
| RD58 | Trading activities | trading_activities | question | value == True |  |  |
| RD59 | Relies on client-provided datasets | client_provided_datasets | question | value == True |  |  |
| RD60 | Large organization | headcount | data | value >= 50 | Headcount incl. contractors | Workday |
| RD61 | Small organization | headcount | data | value <= 30 | Headcount incl. contractors | Workday |
| RD62 | Immature applications or services | immature_apps_pct | question | TBD |  |  |
| RD64 | Contingent staff dependencies | contractor_pct | data | TBD | Contractors ÷ headcount | Workday |
| RD65 | End of life software dependencies | outdated_component_count | data | value > 1 | Distinct outdated components on team assets | Vulnerabilities |
| RD66 | Internet-accessible applications or services | has_internet_exposed_assets | data | value == True | Team has ≥ 1 externally exposed asset | Vulnerabilities |
| RD67 | Data stored or processed in multiple locations | multi_location_data | question | value == True |  |  |
