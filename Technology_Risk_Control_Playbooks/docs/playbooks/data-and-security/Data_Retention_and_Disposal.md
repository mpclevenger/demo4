# Data Retention and Disposal

**Control ID:** DM-04  
**Domain:** Data Management and Integrity  
**Recommended Frequency:** Upon implementation, material change and periodic review  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Technical implementation aligns with applicable data retention and disposal requirements.

Business, Records Management, Data Governance or Legal establish applicable retention, disposal and legal hold requirements. Technology implements those requirements across relevant data stores and supporting components.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Designated policy owners determine retention, disposal and legal hold requirements.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Requirements | Identify applicable retention, disposal and legal hold requirements established by designated business and enterprise functions. |
| Coverage | Identify all relevant production data stores, copies, backup arrangements and supporting components. |
| Implementation | Configure retention or disposal mechanisms and legal hold handling as required; confirm ownership for manual disposal. |
| Validation | Establish checks aligned with applicable requirements. |

## 3. Control Execution

1. Configure and maintain mechanisms in accordance with established requirements.
2. Validate retention and disposal behavior at implementation, material changes and applicable review intervals.
3. Address deviations, including applicable legal hold or disposal issues, through designated owners.
4. Retain disposal and validation evidence where applicable.

Map approved rules to applicable stores, copies and archives. Verify that eligible records follow disposal rules and records subject to holds remain protected. Escalate conflicting instructions.

## 4. Evidence Expectations

### Control Design

- Approved retention, disposal and legal hold requirements.
- Data store coverage and configuration or procedures.

### Control Execution

Retain rule references, settings, test results, hold handling and disposal logs. Record which stores and periods were checked and how deviations were resolved.

- Configuration, validation results, disposal records and deviations.
- Remediation and applicable authorized exceptions.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Technology invents retention periods.
- Copies or secondary stores omitted.
- Disposal ignores legal holds.
- No validation of configured behavior.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [DM-05 — Data Governance Compliance](Data_Governance_Coverage.md)
- [BR-01 — Backup Management](../operations-and-resilience/Backup_and_Data_Recoverability.md)
- [GOV-05 — Technology Decommissioning](../governance/Resource_Retirement_and_Decommissioning.md)
