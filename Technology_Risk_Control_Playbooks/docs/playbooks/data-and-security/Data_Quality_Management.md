# Data Quality Management

**Control ID:** DM-02  
**Domain:** Data Management and Integrity  
**Recommended Frequency:** Based on business requirements and data criticality  
**Oversight:** Business

## 1. Purpose and Applicability

Data meets established quality requirements for its intended business use.

Business or data owners define quality criteria, tolerances and exception handling requirements. Technology supports implementation of applicable controls.

Technology supports applicable implementation; the designated oversight function retains accountability for the requirements and assessment.

Business or data owners set quality rules and decide whether affected data may be used.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Ownership | Business or data owners define applicable data quality criteria, tolerances and intended use. |
| Technology role | Implement or support agreed validation mechanisms; do not determine business accuracy criteria independently. |
| Exception handling | Establish impact assessment, disposition and escalation responsibilities with data owners. |

## 3. Control Execution

1. Business or data owners define and approve applicable quality requirements.
2. Perform or oversee agreed quality checks and document results.
3. Technology supports implementation where required.
4. Business or data owners assess exceptions for business impact and oversee resolution.
5. Track agreed corrective actions and validate results when applicable.

Apply approved rules to the relevant data population. Quantify affected records and route failures to the owner for correction or a documented use decision.

## 4. Evidence Expectations

### Control Design

- Business-approved quality criteria, tolerances and ownership.
- Agreed validation methods and exception handling.

### Control Execution

Retain the rule version, scope, tolerance, results, owner decision and repeat checks after correction. Link technical implementation evidence where Technology performs the checks.

- Validation results, identified exceptions and business impact assessment.
- Records of disposition and remediation.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Technology defines business acceptance without business input.
- Quality checks have no thresholds.
- Exceptions lack owner or disposition.
- Transfer reconciliation mistaken for quality validation.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [DM-01 — Data Transfer Reconciliation](Source_to_Target_Reconciliation.md)
- [DM-03 — Business Output Validation](Published_Output_Validation.md)
- [DM-05 — Data Governance Compliance](Data_Governance_Coverage.md)
