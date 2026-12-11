# Risk driver measurability

Calculations are per team (L4 leader) per snapshot month. A blank calculation means there is no viable data source yet, so the driver stays a questionnaire input.

| RD | Driver | Input | Calculation (per team, per month) | Source |
|---|---|---|---|---|
| RD01 | Access to confidential data | Q01 | | |
| RD02 | Access to employee personal data | Q02 | | |
| RD03 | Access to third party personal data | Q03 | | |
| RD04 | Admin rights on desktops | Q04 | | |
| RD05 | Ability to deploy to shared non-prod servers | Q05 | | |
| RD06 | Ability to deploy to production servers | Q06 | Team has ≥ 1 change in the month | Change file (if production only) |
| RD07 | Agent development | Q07 | Team has ≥ 1 repo using an agent framework | GHES dependencies |
| RD08 | Clients based in the EU | Q08 | | |
| RD10 | Team members capable of scripting | Q10 | Team members who authored commits ÷ headcount | GHES commits, Workday |
| RD11 | Diversity of running process types | Q11 | Distinct OSs on team assets; distinct languages in team repos | Vulnerabilities, GHES |
| RD12 | EU members managed from outside the EU | Q12 | Team has ≥ 1 EU member with a non-EU manager | Workday |
| RD13 | High frequency of change | Q13 | Changes in the month | Change file |
| RD14 | On-prem or hybrid hosting | Q14 | Team has ≥ 1 on-prem asset | Vulnerabilities |
| RD15 | Immature change process | Q15 | "Did not use any change control" changes ÷ team changes | Change file |
| RD16 | No agreed, consistent tooling | Q16 | | |
| RD17 | Large number of running processes | Q17 | App services the team owns | Backstage |
| RD18 | Systems at or near EOL | Q18 | Team assets EOL or within 12 months ÷ team assets | Vulnerabilities |
| RD19 | Duplicate of RD17 | Q17 | App services the team owns | Backstage |
| RD20 | Average team size (incl. consultants) | Q20 | Average direct reports per manager, contractors included | Workday |
| RD21 | Legacy languages in codebase | Q21 | Legacy-language bytes ÷ all bytes in team repos | GHES languages |
| RD22 | Broad access to performance data | Q22 | | |
| RD23 | Manual release process | Q23 | | |
| RD24 | Multi-region releases | Q24 | | |
| RD25 | Multiple teams contribute to deliverables | Q25 | Distinct teams of commit authors on team repos | GHES commits, Workday |
| RD26 | Vendors contribute resources | Q26 | | |
| RD27 | Vendor data sets or services required | Q27 | | |
| RD28 | Hosting model | Q09 | Team on-prem assets ÷ team assets | Vulnerabilities |
| RD31 | Reliance on third parties or vendors | Q31 | | |
| RD32 | Small number of running processes | Q17 | App services the team owns | Backstage |
| RD33 | Average team size | Q33 | Average direct reports per manager, employees only | Workday |
| RD34 | Team members based in the EU | Q34 | EU-based members ÷ headcount | Workday |
| RD35 | Regulated activities or products | Q35 | | |
| RD36 | Junior team members | Q36 | | |
| RD37 | Long-tenured team members (10+ years) | Q37 | Members with ≥ 10 years at company ÷ headcount | Workday |
| RD38 | New to current role (< 2 years) | Q38 | Members with < 2 years in job ÷ headcount | Workday |
| RD39 | AI tool use in day-to-day work | Q39 | Team members' commits with an AI marker ÷ their commits | GHES commits |
| RD42 | Reliance on internal teams or services | Q42 | | |
| RD43 | Reliance on internally developed agents | Q43 | | |
| RD45 | Datasets vary with external factors | Q45 | | |
| RD46 | Client facing team members | Q46 | | |
| RD47 | Internally developed agents (count above zero) | Q43 | | |
| RD48 | Outputs directly affect clients | Q48 | | |
| RD49 | Other teams rely on our deliveries | Q49 | | |
| RD50 | Access to sensitive financial data | Q50 | | |
| RD51 | Singular vendor dependencies | Q51 | | |
| RD52 | Diverse, non-standard deliveries | Q52 | | |
| RD53 | Not adequately staffed | Q53 | | |
| RD54 | More than 10% of work overdue | Q54 | Open items past ETA or due date ÷ open items | Action items, Jira |
| RD55 | Immature prioritization process | Q55 | | |
| RD56 | New to the firm in the past year | Q56 | Members with < 1 year at company | Workday |
| RD57 | Real-time or streaming products | Q57 | | |
| RD58 | Trading activities | Q58 | | |
| RD59 | Relies on client-provided datasets | Q59 | | |
| RD60 | Large organization (≥ 50) | Q60 | Headcount incl. contractors | Workday |
| RD61 | Small organization (≤ 30) | Q60 | Headcount incl. contractors | Workday |
| RD62 | Immature applications or services | Q62 | | |
| RD64 | Contingent staff dependencies | Q64 | Contractors ÷ headcount | Workday |
| RD65 | EOL software dependencies | Q65 | Distinct outdated components on team assets | Vulnerabilities |
| RD66 | Internet-accessible apps or services | Q66 | Team has ≥ 1 externally exposed asset | Vulnerabilities |
| RD67 | Data in multiple locations | Q67 | | |
