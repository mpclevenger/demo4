# User Access Review

**Control ID:** AM-03  
**Domain:** Access Management  
**Recommended Frequency:** Quarterly  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management periodically reviews user access to confirm that it remains authorized and appropriate to each individual's responsibilities. Management identifies and addresses unauthorized, unnecessary or excessive access.

This control applies to user access across all applicable technology layers and access paths, including application accounts, native accounts, directory groups, cloud IAM, management interfaces, infrastructure, databases, storage and bastion or jump hosts. It includes privileged and administrative access. Review of non-human identities is addressed under [AM-06](Non_Human_Identity_Management.md) and review of the permissions granted by each role is addressed under [AM-07](Roles_to_Permissions_Review.md).

Management may leverage existing enterprise reviews where their coverage of each applicable access path is demonstrated. Management separately reviews any access not covered by those reviews.

## 2. Control Design

Management should address the following when establishing or evaluating the review.

| Design Consideration | Practice |
|---|---|
| Scope | Identify and document all applicable technology layers and access paths, including application accounts, native accounts, directory groups, cloud IAM, platform and management interfaces, databases, storage, infrastructure and bastion or jump hosts. Review access to the underlying resources as well as access to the jump host, where applicable. |
| Population | Identify authoritative entitlement listings for each access path, including direct assignments, inherited access, local accounts and privileged entitlements. Document the basis for any population exclusions, including the permissions granted, associated risks and existing control coverage. Reevaluate exclusions during each review. Read-only access is not automatically excluded. |
| Enterprise Coverage | Confirm that the enterprise review population includes each relevant resource and entitlement by reconciling it to the source-system populations. Establish how differences between extraction dates will be accounted for and separately review any uncovered access. |
| Direct Assignments | Where access can be granted outside established provisioning workflows, identify direct access assignments and validate their authorization against approved provisioning records or other applicable authorization evidence. Investigate and remediate unauthorized or unexplained assignments. |
| Reviewer | Assign reviewers who understand the resource, business responsibilities and effective permissions. Where a reviewer holds access within the review population, assign an independent reviewer to assess their access. |
| Entitlement Definitions | Provide meaningful role descriptions or effective permission mappings to support informed decisions, leveraging AM-07 where applicable. |
| Timing | Complete the quarterly review within 30 calendar days of quarter-end, in accordance with firmwide requirements. |
| Remediation | Action access removals or modifications identified during the review within five business days of identification, in accordance with firmwide requirements. Confirm that the change took effect at the source, assess associated exposure where appropriate and track exceptions through established firmwide processes. |

The following examples illustrate access that management should consider when determining the applicable review population. Include only those layers and access paths relevant to the technology.

| Technology Layer | Illustrative Access |
|---|---|
| Application | Application roles and native accounts. |
| Platform | Administrative and management permissions. |
| Infrastructure | Operating system and host access. |
| Database | Database roles and direct access. |
| Storage | Direct storage access and permissions. |
| Identity | Directory groups, cloud IAM and inherited access. |
| Alternate Access Paths | Bastion hosts, jump hosts and local accounts. |

## 3. Control Execution

The following activities illustrate how the control can be performed using existing approved processes.

1. Extract the user and entitlement population from each applicable source system as of the relevant review date and retain the unmodified source extracts.
2. Validate that each population is complete and accurate, including scope, extract parameters, counts, direct and inherited entitlements and exclusions. Reevaluate the rationale for each exclusion.
3. Reconcile the applicable source populations to any enterprise review population. Account for differences in extraction dates, investigate discrepancies and address uncovered access before review sign-off.
4. Review each individual's access for continued business need, authorization and appropriate privileges. Record the decision for each entitlement, including any independent review of a reviewer's own access. Where provisioning can be bypassed, identify direct access assignments and validate their authorization.
5. Independently investigate unauthorized or unexplained assignments and assess associated exposure where appropriate. Escalate suspected unauthorized activity through established incident procedures.
6. Complete the review and retain reviewer sign-off within 30 calendar days of quarter-end. Action required access removals and modifications within five business days of identification, confirm the changes at the source and track outstanding actions to resolution in accordance with firmwide requirements.

A point-in-time access review identifies inappropriate access present in the review population. It does not necessarily identify unauthorized access granted and removed between reviews and does not replace the provisioning and deprovisioning controls under AM-01 and AM-02.

## 4. Evidence Expectations

Retain records that demonstrate the review covered the complete and accurate population across applicable access paths, that reviewers made informed and independent decisions, that the review was completed within the required timeframe and that identified access changes were actioned on time.

### Control Design

Maintain current documentation describing:

- The access paths identified and the review process covering each.
- The review schedule, responsible teams and independent review arrangements.
- Source reports, enterprise review configuration and population validation and reconciliation methods.
- Role descriptions or effective permission mappings used to support review decisions.

### Control Execution

Retain the unmodified source populations and, where applicable, enterprise review populations, with extraction dates, parameters, counts and evidence supporting completeness and accuracy.

Retain records identifying:

- Reconciliation of source populations to enterprise review populations, including differences in extraction dates, discrepancies identified and how they were addressed.
- Access excluded from the review and the documented rationale supporting each exclusion.
- The reviewer's decision for each entitlement, the reviewer identity and the date of review, including independent decisions for reviewers' own access.
- The direct assignment authorization validation, where applicable, and the investigation and resolution of unauthorized or unexplained assignments.
- Completed review sign-off and the date of completion.
- Required removals or modifications, the date identified, the date actioned and confirmation of the change at the source.
- Outstanding actions and approved exceptions, where applicable.

Management may leverage existing IAM workflows, service management records and system-generated evidence where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Enterprise review results are relied upon without validating their coverage against source-system populations.
- Local, inherited, underlying infrastructure, database, storage or jump-host access is omitted.
- Jump-host access is reviewed but access to resources reachable through it is omitted.
- Read-only access is excluded without evaluating the associated risk.
- Differences in source and enterprise review extraction dates are not addressed.
- Reviewers approve their own access.
- Access is approved in bulk without evaluating the entitlements held.
- Direct assignments are not validated or explained.
- Reviews or removals are completed outside the required timeframes.
- Required removals or changes are not confirmed at the source.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [AM-01 — Access Provisioning](Access_Provisioning_and_Authorization.md)
- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-04 — Emergency and Break-Glass Access](Alternative_and_Break_Glass_Access.md)
- [AM-06 — Non-Human Identity Review](Non_Human_Identity_Management.md)
- [AM-07 — Roles-to-Permissions Review](Roles_to_Permissions_Review.md)
- [CM-03 — Change Segregation of Duties](../change-and-configuration/Change_Segregation_of_Duties.md)
