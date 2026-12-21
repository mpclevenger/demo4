# Data Transfer Reconciliation

**Control ID:** DM-01  
**Domain:** Data Management and Integrity  
**Recommended Frequency:** Risk-based, aligned with transfer frequency and criticality  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Data retains its completeness and accuracy throughout the transfer process.

Reconciliation methods may include record counts, control totals or hash comparisons, as appropriate. This control addresses transfer integrity rather than the business accuracy of source data.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Technology addresses transfer integrity. Business owners determine acceptable use of unresolved results.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Scope | Identify source-to-target transfers that require integrity validation and the relevant processing boundaries. |
| Reconciliation method | Select record counts, control totals, hash comparisons or other suitable checks based on transfer characteristics. |
| Tolerances | Define acceptable discrepancies and treatment of incomplete, duplicated or transformed records with relevant owners. |
| Reliance | Clarify failure handling and downstream reliance criteria. |

## 3. Control Execution

1. Obtain suitable source and target records or totals for the same transfer and period.
2. Execute the defined comparisons and document results and any discrepancies.
3. Investigate differences and resolve or appropriately disposition them before downstream reliance.
4. Monitor repeat differences and validate resolution as applicable.

Align source and target cutoffs, keys and expected transformations. Check for duplicates and omissions that offset in a row count. Escalate differences before downstream reliance.

## 4. Evidence Expectations

### Control Design

- Transfer scope, source/target definitions and reconciliation methodology.
- Tolerance and exception handling criteria.

### Control Execution

Retain paired extracts or totals, parameters, expected transformations, comparison results and evidence of correction or authorized disposition before release.

- Source and target records or control totals and applicable completeness/accuracy support.
- Reconciliation results, identified discrepancies and disposition.
- Evidence of rerun or correction where applicable.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Comparing nonmatching periods.
- Using row counts where transformations change populations without explanation.
- Unresolved differences before downstream use.
- Confusing transfer integrity with business data quality.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [OP-02 — Job and Workflow Monitoring](../operations-and-resilience/Automated_Job_and_Workload_Monitoring.md)
- [DM-02 — Data Quality Management](Data_Quality_Management.md)
- [DM-03 — Business Output Validation](Published_Output_Validation.md)
