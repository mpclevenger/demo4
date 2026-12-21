# Change Segregation of Duties

**Control ID:** CM-03  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** Quarterly  
**Oversight:** Technology Risk

## Purpose and Applicability

Management periodically reviews effective access to confirm that the ability to develop code is segregated from the ability to deploy it to production, so that no individual can write a change and place it in production without independent review and approval.

This control applies to in-house developed applications. It covers combined effective permissions across source control, pipelines, the database, infrastructure and any other path that bypasses controlled deployment.

Routine application access is excluded from this review and is addressed under [AM-03](../access/User_Access_Review.md). Application capabilities that permit modifications to production application logic, executable content or deployment configurations are included in the segregation of duties assessment.

Management may leverage existing firmwide processes where they address the applicable control requirements.

## Control Design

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

## Control Execution

### Build the conflict analysis

For each in-house application, the application owner identifies who can introduce a change and who can cause it to reach production. The technical team provides effective permissions. A reviewer independent of the access being evaluated resolves identities and tests combinations.

| Capability | What to check |
|---|---|
| Develop | Who can modify code, deployment definitions, scripts or production-bound database objects? |
| Deploy | Who can approve or release their own changes, replace the selected artifact or change a production target? |
| Bypass | Who can override a required gate, modify a deployment identity or make changes directly through an administrative interface? |

Trace a shared deployment identity back to the people who can invoke it, alter its workflow or retrieve its credentials. Distinguish permission to request a protected deployment from permission to release an unreviewed change.

### Perform the quarterly review

1. Extract complete and accurate populations of development and production deployment permissions from each source system.
2. Resolve inherited, direct and combined effective access, and link each individual's accounts.
3. Identify individuals able both to develop and to deploy, or to modify production outside controlled mechanisms.
4. Document the conflict assessment and the reviewer's conclusion.
5. Remove each conflict and confirm the removal at the source, or obtain an approved, time-limited exemption.
6. Track conflicts and exemptions to resolution and retain reviewer sign-off.

### Evaluate and resolve a potential conflict

A developer has no release role in the pipeline but can alter production stored procedures using a separate database account. Link both accounts and assess whether the user can implement their own changes. Check actual privileges and enforced restrictions before concluding.

Record the conflicting capabilities and affected period. Confirm removal at the source or document the authorized exemption, expiration, mitigating control and evidence of its operation. Use CM-02 activity to assess possible use during the exposure period. A clean activity review alone does not resolve the access conflict.

## Evidence Expectations

Retain records that demonstrate the review covered every deployment path and that each conflict was removed or exempted.

### Design Evidence

Maintain current documentation describing:

- The deployment paths and the layers assessed.
- The basis for excluding application access.
- The capabilities defined as conflicting.
- Role and permission mappings and the review approach.
- Firmwide segregation requirements and any approved exemptions in effect.

### Execution Evidence

Retain the raw access populations as extracted from each source system, including the extraction parameters and evidence supporting their completeness and accuracy.

Retain records identifying:

- The linking of each individual's accounts.
- The effective permission and conflict analysis.
- The reviewer's conclusion, identity and date of sign-off.
- Evidence that conflicts were removed, or the approved exemption with its expiration date and the mitigation planned.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## Common Implementation Gaps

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
- [AM-09 — Roles-to-Permissions Review](../access/Roles_to_Permissions_Review.md)
- [CM-01 — Production Change Management](Production_Change_Management.md)
- [CM-02 — Production Change Monitoring](Unauthorized_Change_Detection.md)
