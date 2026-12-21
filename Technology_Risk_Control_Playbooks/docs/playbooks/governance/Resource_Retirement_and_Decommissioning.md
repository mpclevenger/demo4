# Technology Decommissioning

**Control ID:** GOV-05  
**Domain:** Technology Governance  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Technology resources are retired in a controlled manner, and associated risks are addressed.

Management leverages firmwide decommissioning and change processes. Retirement validation includes confirming that retired resources no longer operate or remain accessible and that retained components have documented ownership.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Coordinate retirement with dependent teams and designated retention owners.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Scope | Identify resources, dependencies and data affected by retirement. |
| Requirements | Apply firmwide retirement, change, retention and access removal procedures. |
| Validation | Define how to confirm resources are no longer operational or accessible and retained components have accountable ownership. |

## 3. Control Execution

1. Document retirement authorization and evaluate dependencies, data retention and access implications.
2. Decommission resources using approved processes; remove access and address supporting infrastructure.
3. Verify retirement and retained-resource ownership, including applicable data and backups.
4. Update CMDB and inventory records and resolve residual dependencies.

Confirm dependent services have migrated, remove access and scheduled processing, verify shutdown and assign ownership for retained data and backups.

## 4. Evidence Expectations

### Control Design

- Retirement procedures, authorization and validation criteria.
- Applicable data retention, dependency and inventory requirements.

### Control Execution

Keep retirement authorization, dependency checks, access removal and shutdown records, updated inventory entries and disposition of retained resources.

- Retirement request and authorization, dependency review and completion evidence.
- Access removal and retirement validation.
- Inventory updates and retained component ownership.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Resource marked retired while accessible.
- Data disposed before applicable retention.
- Orphaned infrastructure or credentials.
- CMDB not updated.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [GOV-02 — Technology Asset Inventory Management](Resource_Inventory_Completeness_and_Ownership.md)
- [AM-02 — Access Deprovisioning](../access/Access_Removal.md)
- [DM-04 — Data Retention and Disposal](../data-and-security/Data_Retention_and_Disposal.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
