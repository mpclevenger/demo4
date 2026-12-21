# Change Segregation of Duties

**Control ID:** CM-03  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** Quarterly  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management periodically reviews effective access to confirm that the ability to develop code is segregated from the ability to deploy it to production, so that no individual can write a change and place it in production without independent review and approval.

This control applies to in-house developed applications. It covers combined effective permissions across source control, pipelines, the database, infrastructure and any other path that bypasses controlled deployment.

Routine application access is excluded from this review and is addressed under [AM-03](../access/User_Access_Review.md). Application capabilities that permit modifications to production application logic, executable content or deployment configurations are included in the segregation of duties assessment.

Management may leverage existing firmwide processes where they address the applicable control requirements.

## 2. Control Design

Management should address the following when establishing or evaluating the review.

| Design Consideration | Practice |
|---|---|
| Deployment Paths | Identify every path by which production can be changed, including source repositories, pipelines, database, infrastructure and direct modification. Include the ability to modify pipeline definitions or bypass repository protections. |
| Application Layer | Document the basis for excluding routine application access. Identify and include any application capabilities that permit changes to production logic, executable content or deployment configurations. |
| Effective Access | Identify who holds development and production deployment capabilities on each path, including inherited and direct access. |
| Individuals and Accounts | Assess conflicts by individual, not by account. Link each individual's standard and administrative accounts across all directories in which they hold accounts. |
| Conflict Criteria | Define the capabilities that conflict, based on the application's architecture and firmwide requirements. |
| Reviewer | Assign reviewers who understand the deployment paths and access model, and identify the source for each population. |
| Conflicts | Remove conflicts. Where a conflict cannot be removed, obtain an approved, time-limited exemption while longer-term mitigation is implemented. Apply applicable firmwide remediation and escalation requirements. |

## 3. Control Execution

The following activities illustrate how the control can be performed using existing approved processes.

1. Extract complete and accurate populations of development and production deployment permissions from each source system.
2. Resolve inherited, direct and combined effective access, and link each individual's accounts.
3. Identify individuals able both to develop and to deploy, or to modify production outside controlled mechanisms.
4. Document the conflict assessment and the reviewer's conclusion.
5. Remove each conflict and confirm the removal at the source, or obtain an approved, time-limited exemption.
6. Track conflicts and exemptions to resolution and retain reviewer sign-off.

## 4. Evidence Expectations

Retain records that demonstrate the review covered every deployment path and that each conflict was removed or exempted.

### Control Design

Maintain current documentation describing:

- The deployment paths and the layers assessed.
- The basis for excluding application access.
- The capabilities defined as conflicting.
- Role and permission mappings and the review approach.
- Firmwide segregation requirements and any approved exemptions in effect.

### Control Execution

Retain the raw access populations as extracted from each source system, including the extraction parameters and evidence supporting their completeness and accuracy.

Retain records identifying:

- The linking of each individual's accounts.
- The effective permission and conflict analysis.
- The reviewer's conclusion, identity and date of sign-off.
- Evidence that conflicts were removed, or the approved exemption with its expiration date and the mitigation planned.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Repository access is assessed alone.
- Database or infrastructure write privileges are not considered.
- Pipeline controls are assumed to prevent all direct changes.
- Application capabilities that permit modification of production logic, executable content or deployment configurations are omitted.
- An individual's administrative accounts are not linked to their standard account.
- Standing conflicts have no approved exemption.
- Exemptions have no expiration date or are not revisited.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [AM-03 — User Access Review](../access/User_Access_Review.md)
- [AM-07 — Roles-to-Permissions Review](../access/Roles_to_Permissions_Review.md)
- [CM-01 — Production Change Management](Production_Change_Management.md)
- [CM-02 — Production Change Monitoring](Unauthorized_Change_Detection.md)
