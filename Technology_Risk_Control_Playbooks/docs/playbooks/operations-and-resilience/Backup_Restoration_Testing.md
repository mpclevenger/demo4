# Backup Restoration Testing

**Control ID:** BR-04  
**Domain:** Backup and Recovery  
**Recommended Frequency:** Annually or per firmwide requirements  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Backed-up data and recovery-critical components can be successfully restored and used.

Management selects backup types and resources based on risk and recovery requirements. Existing recovery exercises or actual recoveries may demonstrate restoration and validation.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Reuse a recovery exercise or actual restoration when it demonstrates integrity and usability.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Selection | Define risk-based selection of relevant backup types, resources and recovery-critical data. |
| Criteria | Define what successful restoration, integrity and usability mean for the selected resource. |
| Execution | Establish isolated or otherwise approved restoration arrangements and accountable validators; leverage existing exercises or actual recoveries where coverage is demonstrable. |

## 3. Control Execution

1. Select backups based on approved risk and recovery requirements.
2. Restore selected resources using established recovery procedures.
3. Validate restored data and components for integrity and usability, not just job completion.
4. Investigate deficiencies, document outcomes and track remediation.

Select representative backups by resource type, age and criticality. Confirm that the restored resource opens, contains expected records and supports its intended function in an approved environment.

## 4. Evidence Expectations

### Control Design

- Restoration test scope and selection rationale.
- Restoration procedure, success criteria and ownership.

### Control Execution

Keep the selection rationale, backup identifier and date, restore results, integrity and usability checks, reviewer conclusion and retest results for failures.

- Selected backup identifiers, restoration records and actual results.
- Integrity and usability validation.
- Deficiency investigation, remediation and follow-up results.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Counting successful backup jobs as restoration evidence.
- Restoring data without validation.
- Tests omit critical backup types.
- Unresolved failed restorations.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [BR-01 — Backup Management](Backup_and_Data_Recoverability.md)
- [BR-02 — Disaster Recovery Planning](Recovery_and_Continuity_Planning.md)
- [BR-03 — Disaster Recovery Testing](Recovery_and_Resilience_Testing.md)
