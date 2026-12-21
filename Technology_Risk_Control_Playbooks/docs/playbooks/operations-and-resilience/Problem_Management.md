# Problem Management

**Control ID:** OP-07  
**Domain:** Technology Operations  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management investigates significant or recurring technology incidents, identifies underlying causes and contributing factors, assigns and tracks corrective actions, and evaluates their effectiveness where applicable.

Apply firmwide problem management criteria to determine which incidents or patterns warrant investigation. Use existing incident reviews and trend analysis to identify repeated lower-severity events that may share a cause. Individual incidents can remain under OP-06 when they do not meet the criteria.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Identification | Define how incident owners refer qualifying events and how teams identify recurring patterns across services, dependencies and reporting periods. |
| Ownership | Identify who coordinates the investigation, who owns each action and who determines whether closure criteria are met. |
| Investigation | Use the firm's established process to distinguish observed symptoms, immediate causes and contributing factors. Identify related control weaknesses where applicable. |
| Corrective Actions | Establish how teams assign owners and target dates, escalate delays and assess remaining risk. |
| Effectiveness | Identify the expected outcome of each action and how the team can verify it, such as a targeted test or results from subsequent processing cycles. |

## 3. Control Execution

1. Review qualifying incidents and recurring patterns against firmwide criteria. Link related incidents to the relevant problem record.
2. Use timelines, logs and other available evidence to investigate the cause and contributing factors. Record the evidence supporting each conclusion.
3. If the cause remains uncertain, document the investigation performed, outstanding questions, associated risks, interim mitigations and any further investigation planned. Distinguish confirmed findings from possible explanations.
4. Assign corrective actions, owners and target dates. Track progress and escalate overdue actions through established procedures. Apply CM-01 to production changes.
5. Where applicable, verify whether the actions addressed the identified cause or reduced the likelihood or impact of recurrence. Investigate ineffective actions and adjust the plan.
6. Document the closure decision under firmwide criteria. Identify any remaining risks and link outstanding work to its owner and tracking record. Use GOV-06 where formal risk acceptance is required.

### Example

An overnight job stops when storage fills. The operations team restores processing by allocating more space. The investigation finds that the capacity forecast omitted a new workload. The capacity owner updates the forecast and intervention thresholds under OP-04, then compares subsequent peak usage with the revised forecast to assess whether the change provided sufficient warning.

## 4. Evidence Expectations

### Control Design

Reference the firmwide investigation and closure criteria, incident trend reports, assigned responsibilities and procedures for tracking and escalating corrective actions.

### Control Execution

- **Coverage.** Retain or reference the incident and problem populations used for the assessment, including reporting periods, filters and checks supporting completeness and accuracy. Keep the trend analysis or referral records showing how qualifying incidents and patterns were identified.
- **Investigation.** Keep linked incident records, supporting analysis, contributing factors and conclusions. When the cause remains uncertain, include unresolved questions, exposure and mitigation decisions.
- **Corrective actions.** Record owners, target dates, progress, applicable escalations and evidence of completed work.
- **Effectiveness and closure.** Keep applicable test results or subsequent operating data, the reviewer's conclusion, the closure decision and date, and the disposition of remaining risks.

Use existing incident, problem and change records where they provide this evidence. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Teams review incidents individually and overlook recurring failures.
- The investigation records a symptom as the root cause or presents an unverified explanation as fact.
- Actions lack owners or target dates, and overdue work receives no follow-up.
- The team closes a problem after implementing a fix without evaluating whether it worked where required.

## Related Controls

- [OP-06 — Incident Management](Incident_Management.md)
- [OP-04 — Capacity Management](Capacity_and_Performance_Management.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
- [GOV-06 — Technology Risk Exception Management](../governance/Exception_Management.md)
