# Non-Human Identity Management and Review

AM-05 and AM-06 are distinct controls sharing this playbook. AM-05 addresses identity authorization and lifecycle management. AM-06 addresses annual recertification in Q2. AM-08 addresses credential rotation. Management may leverage a common non-human identity inventory across all three controls.

## AM-05 — Non-Human Identity Management

**Control ID:** AM-05  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

### Purpose and Applicability

Management maintains accountable ownership, documented business justification and appropriate permissions for non-human identities throughout their lifecycle.

This control applies to service accounts, service principals, workload identities and deployment identities across all relevant technology layers. Where shared accounts exist, management documents their intended purpose, authorized users and applicable credential management arrangements. Account classification reflects intended use rather than whether credentials are shared.

Management documents business justification and obtains appropriate authorization for elevated permissions and interactive access where permitted. Cybersecurity retains responsibility for credential protection standards. Management may leverage existing firmwide processes where they address the applicable control requirements.

### Control Design

Management should address the following when establishing or evaluating non-human identity management.

| Design Consideration | Practice |
|---|---|
| Inventory | Maintain an inventory of applicable non-human identities across all relevant technology layers. Record each identity's owner, purpose, effective permissions, credential type and credential management or rotation method, as applicable. AM-06 and AM-08 may leverage this inventory. |
| Authorization | Assign an accountable owner, document the business purpose and obtain appropriate authorization of the requested permissions before creating or modifying the identity. |
| Access | Restrict effective permissions to the documented function. Document justification and obtain appropriate authorization for elevated permissions and interactive logon capability where required and permitted. |
| Credential Management | Manage credentials in accordance with firmwide credential protection, vaulting and retrieval requirements. Where supported, consider managed service accounts or other approved identity mechanisms that reduce reliance on manually managed credentials. Credential protection is addressed under SEC-03 and credential rotation under AM-08. |
| Lifecycle | Establish a process for changes in owner, purpose, permissions or credential management arrangements, and for retirement when an identity no longer serves its purpose. |

### Control Execution

#### Select the lifecycle activity

=== "Create or modify"

    1. The requester identifies the workload, environment, accountable owner, business purpose and minimum permissions. Explain any standing elevation or interactive login.
    2. The authorized approver reviews the actual capabilities requested and records approval before creation or change.
    3. The administrator grants the approved rights and checks effective access, including inherited permissions. Confirm that the intended workload can operate.
    4. Record the identity, dependencies, permissions, authorization and credential arrangements in the inventory.

=== "Transfer ownership"

    1. The current and receiving teams confirm the workload, dependencies and continued need. Escalate an unassigned identity to the responsible technology owner.
    2. Record acceptance by the new owner. Reassess permissions and update vault checkout rights, failure notifications and rotation responsibilities.
    3. Confirm the resulting access at the source and update the inventory when the change takes effect.

=== "Retire"

    1. The owner identifies dependent workloads, jobs and pipelines. Coordinate replacement or retirement before disabling a production dependency.
    2. The administrator stops use, removes grants and invalidates associated credentials. Confirm that no alternate authentication path remains.
    3. Check dependent services, record the retirement time and update the inventory. Retain the authorization and target confirmation.

#### Account for credentials

For each identity, record the credential type, rotation method and responsible team. Verify applicable vaulting and checkout controls under SEC-03. Record how managed or short-lived authentication works. Refer persistent credentials to AM-08. Never include credential values in the inventory or evidence.

Correct unexpected permissions promptly and investigate unauthorized use. The annual Q2 review does not replace updates when ownership or permissions change.

### Evidence Expectations

Retain records that demonstrate each identity is appropriately authorized, has an accountable owner and has permissions appropriate to its documented purpose.

#### Design Evidence

Maintain current documentation describing:

- The non-human identity inventory, applicable technology layers and ownership model.
- Provisioning and authorization requirements.
- Permission definitions and applicable credential management arrangements.
- The process for maintaining the inventory, including credential type and rotation method where applicable.

#### Execution Evidence

Retain records identifying:

- The authorized identity, named accountable owner and documented business purpose.
- Approval of assigned permissions and subsequent modifications.
- The actual permissions assigned, including applicable resource scope.
- Justification and appropriate authorization for elevated permissions and interactive logon where applicable.
- Applicable credential management arrangements, such as approved vaulting, managed rotation or persistent-credential-free authentication.
- Inventory updates and retirement or remediation records where applicable.

Management may leverage existing records where they demonstrate the applicable requirements. Do not retain actual passwords, secrets, tokens, private keys or other sensitive credential values in control evidence. Retain evidence in accordance with firmwide requirements.

### Common Implementation Gaps

- Deployment or workload identities are omitted from the inventory.
- Identities have no accountable owner or documented business purpose.
- Shared accounts lack documented purpose, authorized users or applicable credential management arrangements.
- Standing administrative rights or interactive logon capabilities lack documented justification or appropriate authorization.
- Effective permissions cannot be tied to the intended function.
- The inventory does not identify applicable credential management or rotation methods.
- The inventory is not updated when an identity changes or is retired.

Management addresses identified gaps in accordance with established firmwide processes.

### Related Controls

- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-07 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
- [SEC-03 — Secrets and Credential Protection](../data-and-security/Secrets_and_Credential_Protection.md)
- AM-06 — Non-Human Identity Review (see below).
- [AM-08 — Non-Human Identity Credential Rotation](Non_Human_Identity_Credential_Rotation.md)

---

## AM-06 — Non-Human Identity Review

**Control ID:** AM-06  
**Domain:** Access Management  
**Recommended Frequency:** Annual  
**Oversight:** Technology Risk

### Purpose and Applicability

Management periodically reviews non-human identities to confirm continued business need, accountable ownership and appropriateness of assigned permissions. Management addresses obsolete identities, inappropriate privileges and other identified exceptions.

Management completes annual recertification in Q2. The review covers all non-human identities within the scope of AM-05, across all relevant technology layers, including elevated permissions and, where applicable, authorization to retrieve or use associated credentials.

Management may leverage existing firmwide processes where they address the applicable control requirements.

### Control Design

Management should address the following when establishing or evaluating the review.

| Design Consideration | Practice |
|---|---|
| Population | Extract applicable non-human identities and assigned entitlements from source systems across all relevant layers, including service principals, workload identities and deployment identities. Reconcile the source population to the AM-05 inventory, investigate differences and resolve or document outstanding discrepancies. |
| Timing | Perform annual recertification in Q2 in line with the catalog. |
| Reviewer | Assign knowledgeable reviewers who can validate continued business need, ownership and effective permissions. Apply applicable firmwide reviewer independence requirements. |
| Scope of Review | Review the identity's business purpose, continued need, accountable owner and effective permissions. Where applicable, review authorization to retrieve or use associated credentials, including access through authorized groups. Leverage existing enterprise access reviews where coverage is demonstrated. |
| Coverage | Document and validate enterprise review coverage and review identities, entitlements or credential retrieval access not included in the existing review. |
| Exception Management | Document required removals, permission adjustments and other corrective actions. Complete remediation in accordance with firmwide requirements and validate completion at the source system. |

### Control Execution

#### Establish the Q2 population

The coordinator obtains dated identity and permission listings from directory services, cloud platforms, applications, deployment tools and underlying resources. Include local, disabled, dormant and managed identities. Match the source listings to the AM-05 inventory by stable identifier and resource.

Validate filters, dates and counts. Investigate identities present on only one list. Compare enterprise campaign coverage with the source listings and separately review omitted identities.

#### Review each identity

The accountable owner explains the current workload, consumers and business need. The reviewer checks actual permissions against that purpose, including inherited rights, interactive access, privileged roles and who can retrieve a vaulted credential.

| Finding | Reviewer action |
|---|---|
| Current and appropriate | Record the confirmed owner, purpose, required permissions and decision to retain. |
| Excessive permissions or checkout rights | Identify the rights to remove. Confirm the workload can continue with the reduced access. |
| Unknown owner or unclear use | Investigate dependencies and recent activity. Escalate unconfirmed ownership and restrict exposure. Do not certify based solely on recent use. |
| Obsolete identity | Coordinate safe retirement under AM-05 and verify that the identity can no longer authenticate. |

#### Complete the annual review

Record a dated decision for each identity and complete sign-off in Q2. Assign corrections to responsible teams under firmwide timeframes. Verify changes at the source and track unresolved actions. Use the [Access Lookback Assessment](Access_Lookback_Assessment.md) where inappropriate access existed, including workload activity and human credential retrieval.

### Evidence Expectations

Retain records that demonstrate the review covered the applicable population, reviewers assessed the required attributes and management addressed identified exceptions.

#### Design Evidence

Maintain current documentation describing:

- The review schedule, review responsibilities and applicable source systems.
- The review criteria for ownership, business purpose, continued need, effective permissions and applicable credential retrieval access.
- The method for reconciling source-system populations to the AM-05 inventory and validating enterprise review coverage.
- The process for tracking and validating required remediation.

#### Execution Evidence

Retain records identifying:

- The complete and accurate source-system population, extraction parameters and supporting validation.
- Reconciliation to the maintained identity inventory, identified differences and their disposition.
- The completed Q2 recertification, including reviewer decisions on ownership, business purpose, continued need and permissions for each identity.
- Records demonstrating review of authorized credential retrieval or use, where applicable, or supporting evidence of existing enterprise review coverage.
- Dated reviewer sign-off and documented corrective actions.
- Source-system evidence that required identity removals, permission adjustments or other applicable changes were completed, and records of outstanding actions.

Management may leverage existing records where they demonstrate the applicable requirements. Do not retain sensitive credential values in control evidence. Retain evidence in accordance with firmwide requirements.

### Common Implementation Gaps

- The review covers only service accounts represented in the identity management system.
- Source-system records are not reconciled to the maintained inventory.
- Reviewers do not assess effective permissions or applicable credential retrieval access.
- The recertification is signed off without a complete and accurate population.
- Obsolete or orphaned identities remain active or retain inappropriate permissions.
- Identified removals or adjustments are not completed or validated at the source system.

Management addresses identified gaps in accordance with established firmwide processes.

### Related Controls

- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-07 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
- AM-05 — Non-Human Identity Management (see above).
- [AM-08 — Non-Human Identity Credential Rotation](Non_Human_Identity_Credential_Rotation.md)
