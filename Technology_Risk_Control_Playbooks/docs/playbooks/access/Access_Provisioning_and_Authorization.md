# Access Provisioning

**Control ID:** AM-01  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management authorizes access before granting it and limits permissions to what each person needs to perform their responsibilities.

This control covers new and modified user access across all applicable technology layers, including standard, privileged, administrative and temporary access. Follow [AM-04](Alternative_and_Break_Glass_Access.md) for emergency use and [AM-08](Non_Human_Identity_Management.md) for annual non-human identity recertification.

## Control Design

The application or technology owner documents how each access path works and who is responsible for it. Use existing firmwide identity and access management (IAM) processes wherever they cover the requirements below. Identify and address any gaps.

| Design consideration | What to establish |
|---|---|
| Access paths | Identify where people can grant or change access, including SailPoint, directory groups, native accounts, administrative consoles and delegated administration. Map each path to an approved process. |
| Entitlements | Describe what each role or permission allows, which resources it covers and which responsibilities justify it. Include inherited privileges and conflicting combinations. |
| Approval authority | Identify authorized approvers and delegates. Prevent self-approval and separate approval and provisioning duties in accordance with firmwide requirements. |
| Provisioning authority | Restrict grants to authorized personnel or controlled automation. Restrict direct changes that bypass approved workflows. |
| Elevated access | Require a specific justification and approval from someone authorized to grant the elevated entitlement. |
| Temporary access | Require an approved expiration date and establish how access will expire or be removed under AM-02. |
| Automation | Document eligibility sources, entitlement mappings, target confirmation and failure handling. Identify who reviews rules and how often. Manage changes through established change procedures. |
| Traceability | Retain system records linking each actual grant or change to its authorization. Cover all provisioning paths, including direct assignments. |

## Control Execution

Choose the method based on **how the individual receives authorization**.

- **Manual ticket** — A ticket records the request and approvals.
- **SailPoint** — Access Center routes an individual request for approval. SailPoint or an administrator fulfills it.
- **Rule-based** — An approved rule authorizes access when the person meets defined criteria, even if SailPoint performs the assignment.

!!! warning "What makes a useful business justification?"
    Explain the task, the resource and the level of access required. For example, “I need read-only access to production job history to investigate failed overnight runs while covering operations through June 30.” A statement such as “required for my job” gives the approver too little information to evaluate the request.

=== "Manual ticket"

    ### Submit the request

    The requester selects the appropriate ticket category and records the individual, application, environment, requested role or permission, business justification and any expiration date. For a role change, identify existing access that the person no longer needs and route its removal under AM-02.

    ### Obtain line manager approval

    The line manager confirms that the individual performs the stated duties, has a legitimate business need and has no known conflicting responsibilities or access. Record the decision in the ticket.

    ### Obtain application owner approval

    The application owner or authorized delegate checks the permissions behind the requested role. Confirm that the justification supports the requested access, the role grants the minimum permissions needed and the combination with existing access creates no segregation of duties conflict.

    Return unclear requests for clarification. Resolve conflicts through the applicable firmwide process before granting access. Record the decision in the ticket.

    ### Grant the approved access

    The authorized provisioner checks that all required approvals precede the grant and cover the exact access requested. Grant only the approved permissions, apply any expiration date and record the assignment in the ticket.

    ### Verify the assignment

    Use the target system to complete the checks below. Attach or reference the assignment record before closing the ticket.

=== "SailPoint"

    ### Submit the request in Access Center

    The requester selects the individual, application and entitlement. Identify the environment, explain the business need and specify any expiration date. Route removal of obsolete access under AM-02.

    ### Review the request

    SailPoint routes the request to the approvers configured for the application. Each designated approver or authorized delegate reviews the request within their authority.

    Confirm that the justification explains the business need, the entitlement grants the minimum permissions required and the combination with existing access creates no segregation of duties conflict. Obtain clarification or reject the request if the information does not support approval. Record the decision in SailPoint.

    ### Fulfill the approved request

    - **Direct provisioning** — SailPoint sends the approved assignment to the target system. The responsible team investigates failed or incomplete transactions.
    - **Manual fulfillment** — The assigned administrator checks the approved request, grants the specified permissions and records the result against the fulfillment task. Link any separate ticket to the SailPoint request.

    ### Confirm fulfillment

    **Direct provisioning.** The responsible team monitors integration failures and assignment discrepancies. Where the integration meets the automation checks below, the team reviews exceptions without manually checking each successful grant. The individual request still requires the configured approvals.

    **Manual fulfillment.** The administrator compares the actual assignment with the approved request and links the target record to the fulfillment task before closing it.

=== "Rule-based"

    ### Approve the rule before use

    The application owner or authorized approver documents the business purpose, eligible population, authoritative attributes and corresponding entitlements. Confirm least privilege, assess conflicting access and approve the rule and mappings before activation.

    ### Validate the rule

    Before activation and after material changes, test representative cases. Confirm that an eligible user receives the intended permissions, an ineligible user receives none through the rule and missing or invalid attributes do not trigger an unintended grant.

    ### Provision access and monitor exceptions

    The automated process evaluates authoritative attributes against the approved rule and grants the mapped entitlement. The responsible team monitors failed, incomplete or unexpected assignments and investigates exceptions. The approved rule authorizes qualifying grants without an individual request.

    ### Maintain the rule

    The owner reviews eligibility criteria and mappings at the established interval and after relevant business or technology changes. Route changes through CM-01 and remove access under AM-02 when eligibility ends.

    !!! note "When an individual request is unnecessary"
        An approved rule can authorize a grant when the individual met its criteria at the time of provisioning. A current department or job title alone cannot establish historical eligibility.

### Create or modify a non-human identity

1. The requester identifies the service account, service principal, workload or deployment identity, its accountable owner, business purpose, dependencies and minimum permissions. Justify privileged or interactive use.
2. The authorized approver reviews the purpose and permissions before creation or modification. The administrator checks the actual assignment and confirms that the workload operates as intended.
3. Record ownership, permissions, credential type, retrieval rights and rotation arrangements in the inventory. Apply firmwide credential protection requirements. Route applicable credentials to AM-07.
4. When ownership changes, confirm acceptance, update responsibilities and remove obsolete retrieval rights. Retain the approval, inventory update and verification results without secret values.

### Verify manually fulfilled requests

For each manual grant, including a SailPoint fulfillment task, the provisioner or designated reviewer compares the target record with the approved request. Check the recipient, environment, resource, permissions and expiration date. Confirm that all required approvals preceded the grant.

### Validate automated provisioning

For SailPoint direct fulfillment and rule-based grants, the team responsible for the integration tests the process before use and after material changes. Confirm that the correct account receives only the authorized permissions, restrictions take effect and failures or mismatches reach the team responsible for resolution.

Management may rely on existing IAM testing and monitoring when they cover the application, mappings and access paths in use.

!!! note "When automation confirms the result"
    Successful automated grants require no separate manual review when the team has validated the workflow, controls changes and monitors exceptions. A message that a request was sent or a task closed does not establish what the target granted. If the integration cannot confirm the result, use a target-system report or another reliable check to identify discrepancies.

Include automatically assigned access in the quarterly user access review under AM-03.

### Resolve exceptions

Investigate failed, incomplete, incorrect or unauthorized grants. Restrict unauthorized access, correct the assignment and confirm the result at the target. If a rule or mapping caused the issue, identify other affected users and correct their access. Document the resolution in accordance with firmwide requirements.

## Evidence Expectations

Use existing records wherever they demonstrate the required activity. Retain evidence in accordance with firmwide requirements.

### Design Evidence

Keep current records showing how the control works and who performs it.

- An inventory of access paths and the workflow covering each.
- Role descriptions, approval responsibilities, delegation rules and provisioning restrictions.
- Workflow settings for approvals, temporary access, target confirmation and exception handling.
- For rule-based access, the approved eligibility criteria, attribute sources, entitlement mappings and change history.

### Execution Evidence

Keep the records below in the systems that already capture them. A successful automated grant does not require a separate ticket, screenshot or reviewer sign-off.

| Activity | Records to keep |
|---|---|
| Manual ticket | Request, justification, dated manager and application owner decisions, and the target assignment record. |
| SailPoint request | Request, justification and approval history. For manual fulfillment, include the linked task and target assignment record. |
| Automated fulfillment | Test results from initial implementation and material changes, including expected and actual permissions at the target. Keep monitoring results and records of failures and corrections. |
| Rule-based authorization | Approved rule and mapping versions, dated review decisions, and the eligibility result or historical attributes that explain why the individual qualified when access was granted. |
| Exception resolution | Investigation, affected accounts, corrective actions and confirmation that the correction took effect. |

For any selected grant, use existing records to trace the authorization to the recipient, resource, environment, actual permission, restrictions, provisioner or automated process and grant timestamp.

Keep system-generated records of additions and modifications across all access paths. For a requested period, be able to produce the original listing and explain how you checked completeness and accuracy, including source systems, extraction dates, filters and counts. This supports assessment without adding a recurring reconciliation to AM-01.

## Common Implementation Gaps

- Approvers rely on a role name without understanding its permissions.
- The recipient approves their own access or receives it before approval.
- An administrator grants access directly outside the approved workflow.
- A closed fulfillment task is the only evidence that access reached the target.
- The team cannot establish which eligibility rule or attributes applied when access was granted.
- Temporary access has no approved expiration date or removal mechanism.

## Related Controls

- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-04 — Emergency and Break-Glass Access](Alternative_and_Break_Glass_Access.md)
- [AM-05 — Password Management Review](Password_Management_Review.md)
- [AM-09 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
