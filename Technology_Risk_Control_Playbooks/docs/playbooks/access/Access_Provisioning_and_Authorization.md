# Access Provisioning

**Control ID:** AM-01  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management authorizes new and modified access before provisioning and restricts assigned permissions to those commensurate with the individual's business responsibilities.

This control applies to new and modified user access across all applicable technology layers, including standard, privileged, administrative and temporary access. Non-human identities are addressed in [AM-05](Non_Human_Identity_Management.md).

Management may leverage existing firmwide IAM processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## 2. Control Design

Management should address the following when establishing or evaluating access provisioning processes.

| Design Consideration | Recommended Practice |
|---|---|
| Access Paths | Identify all mechanisms through which access can be granted or modified, including enterprise IAM, directory groups, native administration interfaces and delegated administration. |
| Entitlement Definitions | Maintain meaningful role and permission descriptions to support informed access approval decisions. |
| Approval Authority | Identify appropriate approvers in accordance with firmwide requirements. |
| Segregation | Prevent individuals from approving their own access. Establish appropriate segregation of approval and provisioning responsibilities in accordance with firmwide requirements. |
| Provisioning Authority | Restrict provisioning capabilities to authorized personnel or controlled automation. |
| Elevated Access | Document business justification and obtain authorization from an approver with authority over the elevated entitlement, in accordance with firmwide requirements. |
| Temporary Access | Define an expiration date at approval and establish how access is removed when it expires under AM-02. |
| Workflow Enforcement | Restrict provisioning outside established authorization workflows. |
| Provisioning Records | Maintain system-generated records of access additions and modifications across applicable provisioning paths to support control assessment and monitoring. |
| Traceability | Maintain records that link actual access assignments to their corresponding authorization. |

## 3. Control Execution

### Standard Provisioning

The following activities represent a typical access provisioning process. Management may leverage existing firmwide workflows to perform these activities.

| Activity | Expected Outcome |
|---|---|
| Request | The request identifies the individual, requested access, business justification and applicable access limitations. For modified access, it identifies existing access no longer required for removal under AM-02. |
| Authorization | An appropriate approver, independent of the individual receiving access, reviews and authorizes access before provisioning. |
| Provisioning | Authorized personnel or automation grant access in accordance with the approved request. |
| Validation | Authorized personnel or controlled automation validate that the provisioned access corresponds to the authorized entitlement, resource and applicable access limitations. |
| Expiration | Establish the approved expiration date and coordinate removal under AM-02. |
| Exception Management | Management identifies, investigates and remediates failed, incomplete, incorrect or unauthorized access assignments in accordance with firmwide requirements. |

A separate manual validation is not necessary where an automated workflow enforces authorized permissions and confirms successful provisioning, provided the workflow configuration is documented and changes to it follow established change management requirements.

### Automated Provisioning

Management may leverage automated provisioning based on approved eligibility rules and entitlement mappings.

Supporting records should demonstrate that:

- The appropriate approval authority authorized the eligibility rules and associated entitlement mappings before implementation.
- Eligibility attributes originate from reliable sources.
- The individual satisfied the applicable eligibility criteria at the time of provisioning.
- The provisioning mechanism granted the corresponding access.
- Changes to eligibility rules and entitlement mappings follow established change management requirements.

An individual access request is not necessary where an eligibility rule approved by the appropriate approver for the entitlement provides the authorization. Removal when eligibility ceases is addressed under AM-02; periodic reviews of access and role permissions are addressed under AM-03 and AM-07.

## 4. Evidence Expectations

Retain documentation and records demonstrating that access provisioning operates as designed, assignments are authorized before implementation and actual entitlements correspond to approved requests.

### Control Design

Maintain current documentation describing:

- How users request and obtain access.
- Who can approve and provision access.
- The roles and permissions available to users.
- The access paths identified and the process covering each.
- How established workflows restrict unauthorized provisioning.
- How existing enterprise IAM processes support access provisioning.
- The configuration of any automated workflow relied upon in place of manual validation.

### Control Execution

Maintain system-generated records of actual access additions and modifications across all applicable provisioning paths. Management should be able to produce a complete and accurate source-system population of provisioning activity for a specified assessment period, including supporting information used to validate the population.

For each access assignment or modification, retain records identifying:

- The individual receiving access.
- The requested entitlement and business justification.
- The individual who authorized the access and the date and time of approval.
- The actual entitlement provisioned and applicable resource or environment.
- Evidence that the actual assignment corresponds to the authorized access.
- The individual or automated process that provisioned the access.
- The date and time of provisioning.
- Applicable access limitations, including expiration dates.
- The resolution of any identified exceptions.

For automated provisioning, retain the approved eligibility rules effective at the time of the grant, evidence that the individual met those rules and records of the resulting access assignment.

Management may leverage existing IAM workflows, service management records and system-generated evidence. Separate documentation is not necessary where existing records demonstrate the applicable requirements.

Retain evidence in accordance with firmwide retention requirements. The ability to produce a reliable actual-grant population supports assessment; it does not establish a separate recurring reconciliation control under AM-01.

## 5. Common Implementation Gaps

- Access requests lack sufficient entitlement or business justification details.
- Individuals can approve their own access.
- Administrators can bypass established access authorization workflows.
- Provisioning records do not identify the actual entitlements assigned.
- Access approval occurs after provisioning.
- Provisioned access exceeds what was approved.
- Automated provisioning rules lack documented authorization.
- Enterprise IAM workflows do not cover all applicable access paths.
- Temporary access lacks approved expiration or a removal mechanism.

Management addresses identified gaps in accordance with established firmwide processes.

## Related Controls

- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-04 — Emergency and Break-Glass Access](Alternative_and_Break_Glass_Access.md)
- [AM-05 — Non-Human Identity Management](Non_Human_Identity_Management.md)
- [AM-07 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
