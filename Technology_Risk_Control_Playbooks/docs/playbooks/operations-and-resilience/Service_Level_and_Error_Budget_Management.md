# Service Level and Error Budget Management

**Control ID:** OP-05  
**Domain:** Technology Operations  
**Recommended Frequency:** Continuous  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management monitors service reliability against established service-level objectives and error budgets. Management evaluates cumulative performance, consumption trends and actual or anticipated breaches, and takes corrective action to address reliability risks.

This control applies only to technologies subject to established firmwide service reliability and error budget requirements. Record the applicable requirement and services it covers. Services outside that scope may still require service health and availability monitoring under OP-03.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Coverage and Ownership | Identify covered services and accountable owners. Compare the service inventory with the services included in reliability reporting. |
| Objectives and Indicators | For each service, identify the approved service-level objective (SLO), the indicator used to measure it and the measurement window. Select indicators that reflect critical service functions. |
| Error Budget | Define the allowable amount of unsuccessful service within the window in the same units as the indicator. Document how to calculate the amount consumed and remaining. |
| Measurement Integrity | Identify source records, calculation rules and permitted exclusions, including how planned maintenance and missing data affect results. Validate report calculations against source records. |
| Review and Response | Define the management review schedule, intervention thresholds and escalation responsibilities under firmwide requirements. Include rapid consumption and anticipated exhaustion. |
| Revisions | Document and authorize revisions to objectives, budgets, calculation methods and exclusions. Retain effective dates, prior definitions and enough history to explain the impact on reported performance. |

## 3. Control Execution

1. Monitor each covered service continuously. Check for missing data and investigate measurement gaps before drawing conclusions about reliability.
2. Compare the budget consumed with the time remaining in the measurement window. Assess whether the current trend puts the service at risk of exhausting its budget.
3. Review cumulative results with accountable management at the established intervals. Act on applicable thresholds as they occur. Record the decision and rationale, including when no additional action is warranted.
4. For actual or anticipated breaches, follow the established response criteria. Actions may include prioritizing reliability improvements, addressing capacity constraints, referring recurring failures for problem management or escalating unresolved risks.
5. Assign owners and target dates for corrective actions. Check subsequent results to determine whether the actions improved reliability. Explain the effect of any approved measurement revisions separately.

Budget exhaustion triggers an assessment of management's response. Evaluate whether management identified the issue and followed the applicable requirements before concluding that the control failed.

### Example of a Time-Based Availability Objective

A 99.9% availability objective over 30 days allows 43.2 minutes of unavailability when every minute counts. If the service loses 35 minutes in the first five days, it has used about 81% of its budget with 25 days remaining. The owner assesses the likelihood of further disruption and applies the established intervention criteria.

## 4. Evidence Expectations

### Control Design

Keep the applicable firmwide requirements, covered service inventory, owners, approved objectives, indicators, calculation methods, measurement windows, review schedule and response criteria.

### Control Execution

- **Coverage and accuracy.** Retain the service-to-report comparison, source metrics, calculation checks and the treatment of missing data or excluded events.
- **Consumption.** Keep dated results showing actual performance, budget consumed and remaining, trends and threshold crossings.
- **Management decisions.** Record who reviewed the results, when, the assessment of actual or anticipated breaches and the response selected.
- **Follow-up.** Keep action owners, target dates, escalation records and subsequent results showing whether the actions worked.
- **Revisions.** Retain approvals, effective dates and the effect of changed objectives, calculation rules or exclusions on reported results.

Use existing reports, review records and action trackers where they demonstrate these requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- A covered service or critical function is missing from the report.
- Missing observations count as successful service without supporting evidence.
- The team waits for exhaustion despite an earlier intervention threshold.
- Undocumented exclusions or revised targets obscure historical performance.
- Management closes corrective actions without evaluating subsequent reliability.

## Related Controls

- [OP-03 — Service Health and Availability Monitoring](Platform_Health_and_Availability_Monitoring.md)
- [OP-04 — Capacity Management](Capacity_and_Performance_Management.md)
- [OP-06 — Incident Management](Incident_Management.md)
