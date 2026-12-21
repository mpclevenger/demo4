# Job and Workflow Monitoring

**Control ID:** OP-02  
**Domain:** Technology Operations  
**Recommended Frequency:** Continuous  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management monitors production jobs and workflows against established execution requirements, investigates processing exceptions, assesses downstream impacts and performs appropriate recovery and escalation activities.

This control covers scheduled, batch and event-driven processing. Management may rely on existing monitoring and scheduling services where they cover applicable workloads. Business owners define data quality requirements under DM-02. DM-01 addresses transfer completeness and accuracy.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Coverage | Identify production jobs, workflows, dependencies and accountable teams. Compare the inventory with monitoring coverage. |
| Expected Execution | Define schedules or triggering conditions, expected start and completion windows, required processing steps and deadlines based on criticality and downstream needs. |
| Detection | Detect missed, failed, late, suspended and incomplete executions. Compare expected starts with actual runs so that a missed execution can be detected even when no failure event exists. For event-driven work, identify how qualifying events are linked to expected runs. |
| Response | Route alerts to the responsible team. Define escalation criteria based on business impact, deadlines and recovery status. |
| Recovery | Define retry limits, recovery criteria and procedures for restarts, reruns and backfills. Identify when staff must intervene and when existing procedures require authorization. |

## 3. Control Execution

1. Monitor expected and actual execution continuously through the applicable monitoring services. Check for upstream delays that prevent downstream work from starting.
2. Investigate exceptions. Determine which steps completed, what remains outstanding and whether downstream processing or business deadlines are affected.
3. Before restarting or reprocessing, assess whether partial results could cause duplicates or omissions. Check whether downstream teams have already used affected outputs. Follow established recovery procedures and obtain any required authorization.
4. Verify that recovery completed the required processing and address any missed deadlines or downstream consequences. A successful retry may resolve the exception when execution requirements are met and no downstream impact remains.
5. Escalate unresolved or material issues under firmwide incident criteria. Existing monitoring records may demonstrate resolution where no separate incident ticket is required.

For example, if a nightly workflow stops after posting some records, confirm which records were posted before restarting. After recovery, verify that the remaining steps completed and that downstream processing resumed as expected.

## 4. Evidence Expectations

### Control Design

Retain the workload inventory, expected schedules or event triggers, dependencies, completion criteria, alert routing, retry limits and escalation responsibilities. Keep the comparison of applicable workloads to monitoring coverage.

### Control Execution

- **Monitoring coverage.** Retain execution histories and monitoring results showing how the team detects failures and missed starts. For a missed start, retain the expected schedule or qualifying event and the alert or comparison identifying the absence of a run.
- **Exception population.** Keep source records for the assessment period, including extraction dates, parameters and checks supporting completeness and accuracy. Include missed executions and exceptions resolved through automated retries.
- **Investigation and recovery.** Retain the affected run or expected execution, investigation, downstream impact assessment, recovery action and outcome. Where automated recovery suffices, use retry history and completion records.
- **Escalation.** Reference incident records when escalation criteria were met and retain evidence of outstanding actions and their resolution.

Use existing records where they demonstrate these requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Monitoring detects failed jobs but misses jobs that never start.
- A workflow reports success even though a required step did not complete.
- A successful retry hides a missed business deadline.
- A rerun duplicates previously completed work.
- Alerts reach a queue with no assigned responder.

## Related Controls

- [OP-01 — System Logging and Reliability](Audit_Logging_and_Reliability.md)
- [OP-03 — Service Health and Availability Monitoring](Platform_Health_and_Availability_Monitoring.md)
- [OP-06 — Incident Management](Incident_Management.md)
- [OP-07 — Problem Management](Problem_Management.md)
- [DM-01 — Data Transfer Reconciliation](../data-and-security/Source_to_Target_Reconciliation.md)
- [DM-02 — Data Quality Management](../data-and-security/Data_Quality_Management.md)
