# Risk driver measurability

Calculations are per team (L4 leader) per snapshot month. Drivers scored by a question have no calculation and stay questionnaire inputs until a data source exists.

| RD | Driver | Section | Scored by | Rule | Calculation (per team, per month) | Source |
|---|---|---|---|---|---|---|
| RD01 | Access to confidential data | questions | confidential_data_access | value == True |  |  |
| RD02 | Access to employee personal data | questions | employee_personal_data_access | value == True |  |  |
| RD03 | Access to third party personal data | questions | third_party_personal_data_access | value == True |  |  |
| RD04 | Administrative rights on desktops | questions | desktop_admin_rights | value == True |  |  |
| RD05 | Ability to deploy to shared non-production servers | questions | nonprod_deploy_access | value == True |  |  |
| RD06 | Ability to deploy to production servers | data | team_has_production_changes | value == True | Team has ≥ 1 change in the month | Change file (if production only) |
| RD07 | Agent development | data | uses_agent_frameworks | value == True | Team has ≥ 1 repo using an agent framework | GHES dependencies |
| RD08 | Clients based in the EU | questions | eu_client_pct | TBD |  |  |
| RD09 | (description not in the files provided) | data | onprem_asset_pct | TBD | Team on-prem assets ÷ team assets | Vulnerabilities |
| RD10 | Team members capable of scripting | data | commit_author_pct | TBD | Team members who authored commits ÷ headcount | GHES commits, Workday |
| RD11 | Diversity of running process types | questions | hosting_architecture_diversity | value != 'Minimal diversity' |  |  |
| RD12 | EU team members managed from outside the EU | data | eu_members_with_non_eu_manager | value == True | Team has ≥ 1 EU member with a non-EU manager | Workday |
| RD13 | High frequency of change | data | changes_per_month | TBD | Changes in the month | Change file |
| RD14 | On-premise or hybrid hosting | data | has_onprem_assets | value == True | Team has ≥ 1 on-prem asset | Vulnerabilities |
| RD15 | Immature change process | data | no_change_control_pct | TBD | "Did not use any change control" changes ÷ team changes | Change file |
| RD16 | No agreed and consistent set of tooling | questions | consistent_tooling | value == False |  |  |
| RD17 | Large number of running processes | data | app_services_owned | value >= 20 | App services the team owns | Backstage |
| RD18 | Large percentage of systems at or near end of life | data | eol_asset_pct | value > 20 | Team assets EOL or within 12 months ÷ team assets | Vulnerabilities |
| RD19 | Large number of running processes (duplicate of RD17) | data | app_services_owned | value >= 20 | App services the team owns | Backstage |
| RD20 | Average team size (inclusive of consultants) | data | avg_team_size_incl_contractors | TBD | Average direct reports per manager, contractors included | Workday |
| RD21 | Legacy languages in codebase | data | legacy_language_pct | value >= 30 | Legacy-language bytes ÷ all bytes in team repos | GHES languages |
| RD22 | Broad access to performance data | questions | performance_data_access | value == 'Broad' |  |  |
| RD23 | Manual release process | questions | release_automation | value in ['Manual', 'Semi-Automated'] |  |  |
| RD24 | Multi-region releases | questions | release_regions | value > 1 |  |  |
| RD25 | Multiple teams contribute to deliverables | data | contributing_teams | value > 1 | Distinct teams of commit authors on team repos | GHES commits, Workday |
| RD26 | Vendors contribute resources | questions | vendor_resources | value > 0 |  |  |
| RD27 | Vendor data sets or services required | questions | vendor_datasets_services | value > 0 |  |  |
| RD28 | On-premise hosting | data | onprem_asset_pct | TBD | Team on-prem assets ÷ team assets | Vulnerabilities |
| RD31 | Reliance on third parties or vendors | questions | vendors_relied_on | value > 0 |  |  |
| RD32 | Small number of running processes | data | app_services_owned | value < 20 | App services the team owns | Backstage |
| RD33 | Average team size | data | avg_team_size_employees | TBD | Average direct reports per manager, employees only | Workday |
| RD34 | Team members based in the EU | data | eu_member_pct | TBD | EU-based members ÷ headcount | Workday |
| RD35 | Regulated activities or products | questions | regulated_scope | value == True |  |  |
| RD36 | Junior team members | questions | junior_pct | value > 30 |  |  |
| RD37 | Long-tenured team members | data | tenure_10y_plus_pct | TBD | Members with ≥ 10 years at company ÷ headcount | Workday |
| RD38 | New to current role | data | new_in_role_pct | TBD | Members with < 2 years in job ÷ headcount | Workday |
| RD39 | AI tool use in day-to-day work | data | ai_marked_commit_pct | TBD | Team members' commits with an AI marker ÷ their commits | GHES commits |
| RD42 | Reliance on internal teams, applications or services | questions | internal_dependencies | TBD |  |  |
| RD43 | Reliance on internally developed agents | questions | internal_agents_relied_on | TBD |  |  |
| RD45 | Dataset volume varies with external factors | questions | dataset_variability | value != 'No variation' |  |  |
| RD46 | Client facing team members | questions | client_facing_pct | value > 0 |  |  |
| RD47 | Reliance on internally developed agents (count above zero) | questions | internal_agents_relied_on | value > 0 |  |  |
| RD48 | Outputs directly affect clients | questions | outputs_affect_clients | value == True |  |  |
| RD49 | Other teams rely on our deliveries | questions | dependent_teams | value > 0 |  |  |
| RD50 | Access to sensitive company financial data | questions | financial_data_access | value == True |  |  |
| RD51 | Singular vendor dependencies | questions | singular_vendor_dependencies | value > 0 |  |  |
| RD52 | Diverse, non-standard deliveries | questions | delivery_diversity | TBD |  |  |
| RD53 | Not adequately staffed | questions | adequately_staffed | TBD |  |  |
| RD54 | More than 10% of work goes overdue | data | overdue_work_pct | value > 10 | Open items past ETA or due date ÷ open items | Action items, Jira |
| RD55 | Immature prioritization process | questions | prioritization_maturity | TBD |  |  |
| RD56 | New to the firm within the past year | data | new_to_firm_count | TBD | Members with < 1 year at company | Workday |
| RD57 | Real-time or streaming products | questions | realtime_streaming | value == True |  |  |
| RD58 | Trading activities | questions | trading_activities | value == True |  |  |
| RD59 | Relies on client-provided datasets | questions | client_provided_datasets | value == True |  |  |
| RD60 | Large organization | data | headcount | value >= 50 | Headcount incl. contractors | Workday |
| RD61 | Small organization | data | headcount | value <= 30 | Headcount incl. contractors | Workday |
| RD62 | Immature applications or services | questions | immature_apps_pct | TBD |  |  |
| RD64 | Contingent staff dependencies | data | contractor_pct | TBD | Contractors ÷ headcount | Workday |
| RD65 | End of life software dependencies | data | outdated_component_count | value > 1 | Distinct outdated components on team assets | Vulnerabilities |
| RD66 | Internet-accessible applications or services | data | has_internet_exposed_assets | value == True | Team has ≥ 1 externally exposed asset | Vulnerabilities |
| RD67 | Data stored or processed in multiple locations | questions | multi_location_data | value == True |  |  |
