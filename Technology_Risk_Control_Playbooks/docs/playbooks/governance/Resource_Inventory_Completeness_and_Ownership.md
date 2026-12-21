# Technology Asset Inventory Management

**Control ID:** GOV-02  
**Domain:** Technology Governance  
**Recommended Frequency:** Ongoing maintenance and periodic reconciliation per firmwide requirements  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Technology resources are accurately inventoried and assigned accountable ownership.

Includes resources across all applicable technology layers. Management leverages enterprise CMDB and native inventory capabilities where coverage is demonstrated.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Use enterprise inventory services where they cover the technology.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Scope | Identify all applicable technology assets across platforms, infrastructure, applications, databases, workspaces, clusters and supporting components. |
| Sources | Use enterprise CMDB and authoritative native inventory sources; identify a suitable independent population. |
| Required attributes | Apply firmwide inventory data requirements and accountable ownership. |
| Reconciliation | Define comparison method and treatment of missing, duplicate or unmanaged assets. |

## 3. Control Execution

1. Maintain inventory records as assets enter, change or leave service.
2. Obtain authoritative independent source populations and reconcile against the inventory.
3. Investigate discrepancies, including unmanaged assets or incorrect ownership; correct or obtain approved disposition.
4. Track outstanding discrepancies and confirm resolution.

Compare independent discovery sources with the inventory in both directions. Align dates and identifiers and investigate missing, duplicate, retired or unowned resources.

## 4. Evidence Expectations

### Control Design

- Inventory scope, authoritative source systems and required attributes.
- Reconciliation approach, roles and applicable cadence.

### Control Execution

Keep dated source listings, extraction scope, counts, matching rules and unmatched items. Link corrections to updated records and track outstanding items.

- Inventory snapshot and independent source population.
- Completeness and accuracy support, reconciliation results and identified differences.
- Ownership updates, remediation or approved exception.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Inventory derived solely from itself.
- Native resources missing from CMDB.
- Resources outside designated management platform untracked.
- Reconciliation differences not resolved.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [GOV-03 — Annual Technology Inventory Attestation](Annual_Technology_Inventory_Attestation.md)
- [GOV-04 — Technology Onboarding and Readiness](Resource_and_Workload_Onboarding.md)
- [GOV-05 — Technology Decommissioning](Resource_Retirement_and_Decommissioning.md)
