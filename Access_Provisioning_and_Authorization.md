# Access Provisioning

**Control ID:** AM-01  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management authorizes access before granting it and limits permissions to what each person needs to perform their responsibilities.

This control covers new and modified user access across all applicable technology layers, including standard, privileged, administrative and temporary access. Follow [AM-04](Alternative_and_Break_Glass_Access.md) for emergency use and [AM-05](Non_Human_Identity_Management.md) for non-human identities.

## 2. Control Design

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

## 3. Control Execution

Choose the method based on **how the individual receives authorization**.

- **Manual ticket** — A ticket records the request and approvals.
- **SailPoint** — Access Center routes an individual request for approval. SailPoint or an administrator fulfills it.
- **Rule-based** — An approved rule authorizes access when the person meets defined criteria, even if SailPoint performs the assignment.

!!! warning "What makes a useful business justification?"
    Explain the task, the resource and the level of access required. For example, “I need read-only access to production job history to investigate failed overnight runs while covering operations through June 30.” A statement such as “required for my job” gives the approver too little information to evaluate the request.

=== "Manual ticket"

    ### 1. Submit the request

    The requester selects the appropriate ticket category and records the individual, application, environment, requested role or permission, business justification and any expiration date. For a role change, identify existing access that the person no longer needs and route its removal under AM-02.

    ### 2. Obtain line manager approval

    The line manager confirms that the individual performs the stated duties, has a legitimate business need and has no known conflicting responsibilities or access. Record the decision in the ticket.

    ### 3. Obtain application owner approval

    The application owner or authorized delegate checks the permissions behind the requested role. Confirm that the justification supports the requested access, the role grants the minimum permissions needed and the combination with existing access creates no segregation of duties conflict.

    Return unclear requests for clarification. Resolve conflicts through the applicable firmwide process before granting access. Record the decision in the ticket.

    ### 4. Grant the approved access

    The authorized provisioner checks that all required approvals precede the grant and cover the exact access requested. Grant only the approved permissions, apply any expiration date and record the assignment in the ticket.

    ### 5. Verify the assignment

    Use the target system to complete the checks below. Attach or reference the assignment record before closing the ticket.

=== "SailPoint"

    ### 1. Submit the request in Access Center

    The requester selects the individual, application and entitlement. Identify the environment, explain the business need and specify any expiration date. Route removal of obsolete access under AM-02.

    ### 2. Review the request

    SailPoint routes the request to the approvers configured for the application. Each designated approver or authorized delegate reviews the request within their authority.

    Confirm that the justification explains the business need, the entitlement grants the minimum permissions required and the combination with existing access creates no segregation of duties conflict. Obtain clarification or reject the request if the information does not support approval. Record the decision in SailPoint.

    ### 3. Fulfill the approved request

    - **Direct provisioning** — SailPoint sends the approved assignment to the target system. The responsible team investigates failed or incomplete transactions.
    - **Manual fulfillment** — The assigned administrator checks the approved request, grants the specified permissions and records the result against the fulfillment task. Link any separate ticket to the SailPoint request.

    ### 4. Verify the assignment

    Use the integration result if it confirms the actual entitlement assigned at the target. If it only confirms that SailPoint sent the request or closed a task, obtain the target assignment record and complete the checks below.

=== "Rule-based"

    ### 1. Approve the rule before use

    The application owner or authorized approver documents the business purpose, eligible population, authoritative attributes and corresponding entitlements. Confirm least privilege, assess conflicting access and approve the rule and mappings before activation.

    ### 2. Evaluate eligibility

    The automated process compares the individual's attributes with the approved criteria. Retain the rule version and the eligibility result or historical source attributes that explain why the individual qualified at that time.

    ### 3. Grant and verify access

    Automation grants the mapped entitlement. The responsible team monitors results, investigates failures and confirms that the target assignment matches the rule. Apply the checks below using the approved rule as the authorization.

    ### 4. Maintain the rule

    The owner reviews eligibility criteria and mappings at the established interval and after relevant business or technology changes. Route changes through CM-01 and remove access under AM-02 when eligibility ends.

    !!! note "When an individual request is unnecessary"
        An approved rule can authorize a grant when the individual met its criteria at the time of provisioning. A current department or job title alone cannot establish historical eligibility.

### Confirm the result for every method

Authorized personnel or controlled automation compare the actual assignment with the authorization. Confirm that:

- The correct person received access to the approved resource and environment.
- The assigned entitlement matches the approved permission or rule mapping.
- All required approvals were in place before the grant.
- Any restrictions and expiration date took effect.

A separate manual check is unnecessary when a documented, change-controlled workflow enforces the approved assignment and confirms the result at the target.

If a grant fails, is incomplete, exceeds approval or lacks authorization, investigate promptly. Restrict unauthorized access, correct the assignment and confirm the result at the target in accordance with firmwide requirements. Record the issue, actions and resolution.

## 4. Evidence Expectations

Use existing records wherever they demonstrate the required activity. Retain evidence in accordance with firmwide requirements.

### Design Evidence

Keep current records showing how the control works and who performs it.

- An inventory of access paths and the workflow covering each.
- Role descriptions, approval responsibilities, delegation rules and provisioning restrictions.
- Workflow settings for approvals, temporary access, target confirmation and exception handling.
- For rule-based access, the approved eligibility criteria, attribute sources, entitlement mappings and change history.

### Execution Evidence

Keep system-generated records of actual additions and modifications across all access paths. For a requested period, be able to produce the original listing and show how you verified its completeness and accuracy, including the systems covered, extraction dates, filters and record counts.

| Method | What to retain for each grant or change |
|---|---|
| Manual ticket | Ticket showing the request, justification, approvers, dated decisions and a reference to the target assignment. |
| SailPoint | Access Center request, justification, approval history and target confirmation. For manual fulfillment, include the linked task and target assignment record. |
| Rule-based | Approved rule and mapping effective at the time, dated eligibility result or historical source attributes, and the resulting assignment. |

For every method, retain the recipient, actual entitlement, resource or environment, provisioner or automated process, grant timestamp and applicable restrictions. Keep the validation result and any investigation, correction and confirmation of resolution.

The activity listing supports assessment. AM-03 covers periodic review of direct assignments that could bypass provisioning workflows.

## 5. Common Implementation Gaps

- Approvers rely on a role name without understanding its permissions.
- The recipient approves their own access or receives it before approval.
- An administrator grants access directly outside the approved workflow.
- A closed fulfillment task is the only evidence that access reached the target.
- The team cannot establish which eligibility rule or attributes applied when access was granted.
- Temporary access has no approved expiration date or removal mechanism.

## 6. Related Controls

- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-04 — Emergency and Break-Glass Access](Alternative_and_Break_Glass_Access.md)
- [AM-05 — Non-Human Identity Management](Non_Human_Identity_Management.md)
- [AM-07 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
