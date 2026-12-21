# Non-Human Identity Review

**Control ID:** AM-08  
**Domain:** Access Management  
**Recommended Frequency:** Annual  
**Oversight:** Technology Risk

## Purpose and Applicability

Management periodically reviews non-human identities to confirm continued business need, accountable ownership and appropriateness of assigned permissions. Management addresses obsolete identities, inappropriate privileges and other identified exceptions.

Management completes annual recertification in Q2. The review covers all non-human identities, across all relevant technology layers, including elevated permissions and, where applicable, authorization to retrieve or use associated credentials.

Management may leverage existing firmwide processes where they address the applicable control requirements.

## Control Design

Management should address the following when establishing or evaluating the review.

| Design Consideration | Practice |
|---|---|
| Population | Extract applicable non-human identities and assigned entitlements from source systems across all relevant layers, including service principals, workload identities and deployment identities. Reconcile the source population to the non-human identity inventory, investigate differences and resolve or document outstanding discrepancies. |
| Timing | Perform annual recertification in Q2 in line with the catalog. |
| Reviewer | Assign knowledgeable reviewers who can validate continued business need, ownership and effective permissions. Apply applicable firmwide reviewer independence requirements. |
| Scope of Review | Review the identity's business purpose, continued need, accountable owner and effective permissions. Where applicable, review authorization to retrieve or use associated credentials, including access through authorized groups. Leverage existing enterprise access reviews where coverage is demonstrated. |
| Coverage | Document and validate enterprise review coverage and review identities, entitlements or credential retrieval access not included in the existing review. |
| Exception Management | Document required removals, permission adjustments and other corrective actions. Complete remediation in accordance with firmwide requirements and validate completion at the source system. |

## Control Execution

### Establish the Q2 population

The coordinator obtains dated identity and permission listings from directory services, cloud platforms, applications, deployment tools and underlying resources. Include local, disabled, dormant and managed identities. Match the source listings to the non-human identity inventory by stable identifier and resource.

Validate filters, dates and counts. Investigate identities present on only one list. Compare enterprise campaign coverage with the source listings and separately review omitted identities.

### Review each identity

The accountable owner explains the current workload, consumers and business need. The reviewer checks actual permissions against that purpose, including inherited rights, interactive access, privileged roles and who can retrieve a vaulted credential.

| Finding | Reviewer action |
|---|---|
| Current and appropriate | Record the confirmed owner, purpose, required permissions and decision to retain. |
| Excessive permissions or checkout rights | Identify the rights to remove. Confirm the workload can continue with the reduced access. |
| Unknown owner or unclear use | Investigate dependencies and recent activity. Escalate unconfirmed ownership and restrict exposure. Do not certify based solely on recent use. |
| Obsolete identity | Coordinate safe retirement under AM-02 and verify that the identity can no longer authenticate. |

### Complete the annual review

Record a dated decision for each identity and complete sign-off in Q2. Assign corrections to responsible teams under firmwide timeframes. Verify changes at the source and track unresolved actions. Use the [Access Lookback Assessment](Access_Lookback_Assessment.md) where inappropriate access existed, including workload activity and human credential retrieval.

## Evidence Expectations

Retain records that demonstrate the review covered the applicable population, reviewers assessed the required attributes and management addressed identified exceptions.

### Design Evidence

Maintain current documentation describing:

- The review schedule, review responsibilities and applicable source systems.
- The review criteria for ownership, business purpose, continued need, effective permissions and applicable credential retrieval access.
- The method for reconciling source-system populations to the non-human identity inventory and validating enterprise review coverage.
- The process for tracking and validating required remediation.

### Execution Evidence

Retain records identifying:

- The complete and accurate source-system population, extraction parameters and supporting validation.
- Reconciliation to the maintained identity inventory, identified differences and their disposition.
- The completed Q2 recertification, including reviewer decisions on ownership, business purpose, continued need and permissions for each identity.
- Records demonstrating review of authorized credential retrieval or use, where applicable, or supporting evidence of existing enterprise review coverage.
- Dated reviewer sign-off and documented corrective actions.
- Source-system evidence that required identity removals, permission adjustments or other applicable changes were completed, and records of outstanding actions.

Management may leverage existing records where they demonstrate the applicable requirements. Do not retain sensitive credential values in control evidence. Retain evidence in accordance with firmwide requirements.

## Common Implementation Gaps

- The review covers only service accounts represented in the identity management system.
- Source-system records are not reconciled to the maintained inventory.
- Reviewers do not assess effective permissions or applicable credential retrieval access.
- The recertification is signed off without a complete and accurate population.
- Obsolete or orphaned identities remain active or retain inappropriate permissions.
- Identified removals or adjustments are not completed or validated at the source system.

Management addresses identified gaps in accordance with established firmwide processes.

## Related Controls

- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-09 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
- [AM-01 — Access Provisioning](Access_Provisioning_and_Authorization.md)
- [AM-07 — Non-Human Identity Credential Rotation](Non_Human_Identity_Credential_Rotation.md)
