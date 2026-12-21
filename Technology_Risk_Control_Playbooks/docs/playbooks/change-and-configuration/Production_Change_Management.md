# Production Change Management

**Control ID:** CM-01  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management assesses, tests, authorizes and implements production changes in accordance with firmwide change management requirements. Management validates implementation results and addresses unsuccessful or unintended changes.

This control applies to production changes across all applicable technology layers, including application code, database objects, infrastructure, configurations, processing logic and deployment pipelines. It covers changes made through automated deployment mechanisms and approved manual processes.

Management leverages existing firmwide change management procedures. Standard changes follow approved, predefined procedures where permitted under firmwide requirements. Emergency changes are addressed under [CM-04](Emergency_Change_Management.md). Periodic reconciliation of actual production changes to approved change records is addressed under [CM-02](Unauthorized_Change_Detection.md).

## 2. Control Design

Management should address the following when establishing or evaluating production change management.

| Design Consideration | Practice |
|---|---|
| Change Scope | Identify all applicable technology layers and mechanisms through which production can be changed, including direct and alternative deployment paths. |
| Change Classification | Apply firmwide change categories and associated requirements. Where standard changes are permitted, identify the approved procedure, its scope and conditions for use. |
| Impact Assessment | Assess the potential effects of the change on operations, dependencies, data integrity and applicable controls. |
| Testing | Define and perform testing commensurate with the nature and risk of the change before implementation, in accordance with firmwide requirements. Document applicable test results and the basis for any permitted deviation. |
| Authorization | Obtain independent review and appropriate authorization before normal production implementation. Prevent self-approval and address material changes to the approved scope or version through the applicable change process. |
| Deployment | Restrict production changes to authorized personnel, controlled automation and approved deployment mechanisms. Include controls governing any permitted manual changes. Development and production implementation conflicts for in-house developed applications are addressed under CM-03. |
| Traceability | Link the approved change to the code, configuration, artifact, version or other modification actually implemented. Where automated deployment is used, maintain reliable records linking the approval to the production deployment. |
| Implementation Validation | Define how management confirms the change was successfully implemented and operates as intended, taking account of its operational impact and applicable requirements. |
| Recovery | Establish appropriate backout or recovery arrangements based on change risk and firmwide requirements. |
| Exception Management | Investigate failed, incomplete, unauthorized or unintended changes, assess associated impact and remediate in accordance with firmwide requirements. Escalate suspected unauthorized activity through established incident procedures. |

## 3. Control Execution

### Normal Changes

The following activities illustrate how the control can be performed using existing approved processes.

1. Document the proposed change, affected resources, purpose, impact assessment and applicable recovery arrangements.
2. Perform applicable testing and document the results. Address unsuccessful testing or deviations in accordance with firmwide requirements before implementation.
3. Obtain the required independent review and authorization before production implementation. Confirm that the approved scope corresponds to the change intended for deployment.
4. Implement the change through an approved deployment mechanism. Retain system-generated or other reliable records of the actual change, including its scope, version or artifact where applicable.
5. Validate that the intended change was successfully implemented and operates as expected. Investigate failed or unintended changes, assess associated impact and apply recovery arrangements where appropriate.
6. Record the implementation outcome and the resolution or approved disposition of identified exceptions.

### Standard Changes

Where firmwide requirements permit standard changes, management may use approved, predefined change procedures rather than obtain a separate approval for every execution. Management should demonstrate that the change meets the approved procedure's scope and conditions, follows the prescribed testing and implementation requirements, and is recorded and validated. Changes outside the approved scope follow the applicable normal or emergency change process.

### Automated Deployment

Management may leverage approved source control and deployment workflows to perform applicable testing, review, authorization, deployment and validation activities. An approved pull request or pipeline approval may satisfy the applicable approval requirement where it aligns with firmwide standards.

Maintain traceability from the authorized change to the actual production deployment. For example, where code is deployed through a pipeline, retain records linking the approved change to the applicable commit, build artifact or version and resulting deployment. Approval of a different version or scope is not evidence that the implemented change was authorized. Changes to the deployment workflow itself follow established change management requirements.

## 4. Evidence Expectations

Retain records demonstrating that production changes were appropriately assessed, tested, authorized and implemented, and that management validated the actual implementation results.

### Control Design

Maintain current documentation describing:

- Applicable production change paths and the approved workflow covering each.
- Change categories, approval responsibilities, testing requirements and implementation validation arrangements.
- Authorized deployment mechanisms, including applicable manual and automated processes.
- How change approvals are linked to actual production changes, including versions or artifacts where applicable.
- Backout or recovery and exception handling requirements.

### Control Execution

Maintain reliable records of actual production changes across applicable technology layers and deployment paths. Management should be able to produce the raw population of actual changes for a specified assessment period, with evidence that it is complete and accurate. This supports assessment and the monitoring performed under CM-02; it does not establish a separate recurring reconciliation control under CM-01.

For each normal change, retain records identifying:

- What was changed, the business or operational justification and the affected production resources.
- The applicable impact assessment, testing performed and results, including any permitted deviations.
- Who independently reviewed and authorized the change, with the approval date and time.
- What was actually implemented, including the resource, version, artifact or configuration where applicable, the individual or automated process performing the change, and the implementation date and time.
- Confirmation that the actual implementation corresponds to the approved change and that the result was validated.
- The investigation and resolution of unsuccessful, unintended or unauthorized changes, including applicable recovery actions.

For standard changes, retain or reference the approved procedure, evidence that the change met its qualifying conditions, and the execution and validation records required by that procedure.

Management may leverage existing change management tickets, source control records, pipeline execution logs and other system-generated evidence where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Production change paths or applicable technology layers are omitted.
- Normal changes are approved after implementation, or individuals approve their own changes.
- Standard change procedures are relied upon for changes outside their approved scope.
- Testing does not reflect the risks or scope of the change.
- Approved change records cannot be linked to the version or configuration actually implemented.
- Direct production changes bypass approved workflows.
- Pipeline definitions or deployment controls are modified outside change management.
- A closed change ticket is relied upon without evidence of actual deployment or implementation validation.
- Failed or unintended changes remain unresolved.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [CM-02 — Production Change Monitoring](Unauthorized_Change_Detection.md)
- [CM-03 — Change Segregation of Duties](Change_Segregation_of_Duties.md)
- [CM-04 — Emergency Change Management](Emergency_Change_Management.md)
- [CM-05 — Environment Segregation](Environment_and_Resource_Segregation.md)
- [DM-06 — Direct Data Modifications](../data-and-security/Direct_Data_Modifications.md)
