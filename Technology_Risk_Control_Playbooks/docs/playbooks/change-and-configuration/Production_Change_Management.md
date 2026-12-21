# Production Change Management

**Control ID:** CM-01  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management tests and authorizes production changes before deployment. A separate deployment team implements the approved change and confirms the result with the change owner.

Follow the firmwide **Technology Change Control** for change classification, required approvals and permitted exceptions. This playbook covers application code, processing logic, database objects, infrastructure, configuration and deployment pipelines across manual and automated deployment paths.

<!-- Link Technology Change Control above to the current firmwide document. -->

## Control Design

The technology owner identifies how each production component can change and assigns responsibility for the activities below. Include direct administrative access and changes to the deployment workflow itself.

| Responsibility | What the team establishes |
|---|---|
| Preparation | The developer or change preparer identifies the change, its intended result and the version, script or configuration to release. |
| Independent testing | Someone other than the developer tests the proposed change. The team defines what must work, what could be affected and how to demonstrate the result. |
| Authorization | An authorized person other than the developer decides whether the change can proceed. Identify the approval route for each category under Technology Change Control. |
| Deployment | A separate deployment team controls production releases. Restrict who can initiate or alter a production deployment, including through a pipeline or service account. Developers cannot deploy their own changes. |
| Validation and recovery | Agree on success criteria, who checks the result and when to stop, reverse the change or use another recovery procedure. |

## Control Execution

### Choose the change category

Use the category defined by Technology Change Control. The method of deployment does not determine the category.

=== "Normal"

    1. **The change owner opens the ticket.** Describe the reason for the change, affected production resources, dependencies, implementation window and recovery plan. Link the proposed version, script or configuration.
    2. **An independent tester checks the proposed change.** Record the version tested, expected result and actual result. Test affected dependencies where relevant. Resolve failed tests and retain the retest results.
    3. **The approver decides whether to release.** Confirm the ticket covers the proposed production targets, the test results support release and the team has a workable recovery plan. Return incomplete requests for clarification. Record the decision before deployment.
    4. **The deployment team confirms readiness.** Compare the approved version and scope with the release package and target. Resolve differences before proceeding.

=== "Standard"

    Standard changes cover expected activities that meet the firm's criteria, such as routine patching.

    1. **The change owner confirms eligibility.** Check the planned work against the applicable standard procedure. Route work outside its scope through the appropriate change process.
    2. **The change owner opens one ticket per patching cycle or workload.** Identify the patch set, intended targets, deployment window and recovery steps. Link the target list or deployment group where it is maintained.
    3. **The independent tester and approver document their decisions.** Link the independent test results for the applicable patch set and the authorization required by Technology Change Control. Make clear which workloads those records cover.
    4. **The deployment team records the results.** Link the execution report to the cycle ticket. Account for successful, failed, skipped and deferred targets. Identify who will resolve outstanding items and retain the results of subsequent attempts.

    !!! example "One ticket covering a patching cycle"
        The ticket covers 40 servers. The patch report shows 37 successful installations, two failures and one deferral. Link the report to the ticket, document the reason for the deferral and track all three outstanding servers. The report provides server-level detail without requiring 40 tickets.

=== "Emergency"

    The change owner documents why the normal timeline cannot meet the need and routes the change to the Change Advisory Board (CAB) under Technology Change Control.

    Follow [CM-04 — Emergency Change Management](Emergency_Change_Management.md) for CAB timing, independent testing, implementation, permitted deviations and retrospective review. Reference the same emergency change record throughout.

### Deploy and confirm the result

1. The deployment team implements the authorized change. Record the target, time, actual version or configuration and the person or process that performed the deployment.
2. The deployment team verifies the production state. For example, confirm the installed patch level or active application version. For automated releases, retain the link between the approved version, the pipeline run and the production target.
3. The change owner checks the intended outcome. For a change to scheduled processing, this might mean checking that the next run completed and the downstream process received the expected output. Record any validation that remains pending.
4. If the change fails or has unintended effects, assess the impact, follow the recovery plan and confirm the resulting state. Escalate incidents through established procedures. Record the outcome and link outstanding actions before closing the ticket under firmwide requirements.

!!! warning "When the release package changes"
    If the tester validated build 42 and the deployment team receives build 43, pause the release. Identify what changed and obtain the testing and authorization applicable to the revised build before deployment.

## Evidence Expectations

### Design Evidence

Keep the applicable Technology Change Control reference, standard change procedures, approval responsibilities and deployment restrictions. Identify how the team links tested and authorized changes to actual releases and how it validates or recovers a deployment.

### Execution Evidence

Use the ticket and linked records to answer the following questions. Existing reports and system records can support multiple targets in the same change.

| Question | What to retain |
|---|---|
| What was authorized? | Change category, justification, affected resources, impact assessment, release identifier, implementation plan and recovery steps. |
| Who independently tested it? | Tester identity, version or patch set, test date, expected and actual results, and any defect resolution or retesting. |
| Who approved it and when? | Approver identity, dated decision and approved scope. For standard changes, include the applicable procedure and evidence that the work qualified. For emergency changes, reference the CAB record under CM-04. |
| What reached production? | Deployment record showing the actor, target, timestamp, version or configuration and result. For automated deployments, retain the initiating team or operator and the automation identity where recorded. |
| Did it work? | Production validation results, failed or deferred items, recovery actions and confirmation of the final state. |

Maintain system-generated production change records across all deployment paths. Be able to produce the original population for a requested period and explain how the team verified its completeness and accuracy. [CM-02](Unauthorized_Change_Detection.md) covers periodic reconciliation to approved changes.

Retain evidence in accordance with firmwide requirements.

## Common Implementation Gaps

- The developer's own testing is the only evidence of independent testing.
- A code review is treated as release authorization without confirming the reviewer had that authority.
- A developer can initiate their own production deployment through a shared pipeline.
- The patching ticket lists successful installations but omits skipped or failed targets.
- A successful pipeline run is the only evidence that the intended change took effect.

## Related Controls

- [CM-02 — Production Change Monitoring](Unauthorized_Change_Detection.md)
- [CM-03 — Change Segregation of Duties](Change_Segregation_of_Duties.md)
- [CM-04 — Emergency Change Management](Emergency_Change_Management.md)
- [CM-05 — Environment Segregation](Environment_and_Resource_Segregation.md)
- [DM-06 — Direct Data Modifications](../data-and-security/Direct_Data_Modifications.md)
