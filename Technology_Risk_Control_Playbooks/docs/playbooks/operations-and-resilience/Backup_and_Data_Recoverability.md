# Backup Management

**Control ID:** BR-01  
**Domain:** Backup and Recovery  
**Recommended Frequency:** Continuous  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Recovery-critical data and technology components are backed up in accordance with established requirements.

Backup coverage, frequency and retention align with firmwide standards and recovery requirements. Management leverages enterprise backup services where coverage is demonstrated.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Perform backups according to established backup schedules and monitor execution on an ongoing basis.

Use enterprise backup services where coverage is demonstrated. BR-04 addresses restoration testing.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Coverage | Identify recovery-critical components and data, including applicable dependencies and native recovery mechanisms. |
| Requirements | Establish backup frequency, retention and coverage from firmwide standards and business recovery needs. |
| Monitoring | Define execution and failure monitoring responsibilities, including when enterprise backup services are leveraged. |

## 3. Control Execution

1. Configure backups in accordance with coverage, schedules and retention requirements.
2. Monitor execution and identify failed, missed or incomplete backups.
3. Investigate exceptions, assess recovery impact and resolve them in accordance with applicable procedures.
4. Validate changes to backup coverage through existing change and inventory processes.

Compare recovery-critical resources with active backup policies and expected runs with actual results. Check for absent runs and assess whether the last usable backup still meets recovery needs.

## 4. Evidence Expectations

### Control Design

- Backup scope and recovery requirements.
- Backup configurations and schedules, retention and ownership.

### Control Execution

Keep the source inventory, policy assignments, schedules, execution history and missed or failed runs. Link each issue to its resolution and the next successful backup.

- Backup coverage inventory and execution records.
- Failure alerts, investigation and remediation or successful rerun evidence.
- Applicable change or exception records.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Assuming enterprise backups capture all resources.
- Backup success without checking missed coverage.
- Failure monitoring has no owner.
- Retention differs from requirements.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [BR-02 — Disaster Recovery Planning](Recovery_and_Continuity_Planning.md)
- [BR-04 — Backup Restoration Testing](Backup_Restoration_Testing.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
