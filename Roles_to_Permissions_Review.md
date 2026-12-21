# Roles-to-Permissions Review

**Control ID:** AM-07  
**Domain:** Access Management  
**Recommended Frequency:** Annual  
**Oversight:** Technology Risk

## Purpose and Applicability

Management periodically reviews roles, groups and their effective permissions to confirm that access capabilities remain consistent with their intended functions, least privilege and applicable segregation of duties requirements.

This control applies to standard and custom roles, groups, permission sets and inherited permissions across all applicable technology layers and access paths, including access to underlying resources that may bypass application or platform-level restrictions.

The review evaluates the permissions associated with roles and groups, rather than whether individual users or non-human identities should retain their assigned access. Those assessments are addressed under AM-03 and AM-06, respectively. Conflicting development and production implementation access for in-house developed applications is addressed under CM-03.

Management may leverage existing firmwide processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## Control Design

Management should address the following when establishing or evaluating the review.

| Design Consideration | Practice |
|---|---|
| Scope | Identify predefined and custom roles, groups, permission sets and inherited permissions across all applicable technology layers and access paths, including underlying infrastructure, databases, storage and administrative interfaces where applicable. |
| Role Inventory | Maintain current role definitions identifying intended functions, associated permissions and appropriate approval authorities. Leverage existing reliable documentation or system records rather than maintaining a duplicate inventory. Write descriptions that allow approvers to understand the access they authorize. |
| Effective Permissions | Assess the permissions each role actually grants. Consider nested groups, inherited permissions, applicable restrictions and explicit denials, and role combinations that expand access or bypass application or platform controls. |
| Segregation of Duties | Identify conflicting capabilities within roles and across role combinations using applicable segregation requirements. Make these mappings available for user access, non-human identity and change segregation of duties reviews, as applicable. |
| Source of Permissions | Obtain role and permission information from the applicable source systems. For in-house developed applications, evaluate the code and configuration implemented in production that define or enforce role permissions. Establish how completeness and accuracy of the information will be validated. |
| Reviewer | Assign knowledgeable reviewers who understand the intended business or operational functions, the technology's access model and applicable segregation requirements. |
| Coverage | Leverage existing enterprise role reviews where the technology's effective permissions are demonstrably covered. Separately review uncovered roles, permission sets and access paths. |
| Role Changes | Apply established change management requirements to modifications of roles and permissions between annual reviews and update affected role definitions and mappings. |
| Exception Management | Address inappropriate permissions and conflicting capabilities through established firmwide processes. Where predefined roles cannot be modified, evaluate restrictions on their assignment or other mitigating controls. Document and obtain approval for exceptions in accordance with firmwide requirements. |

## Control Execution

### Build the annual role inventory

The coordinator extracts all predefined and custom roles, permission sets, groups and inherited grants across every entry path. Include unassigned roles and access to underlying infrastructure, storage and databases. For in-house applications, inspect the deployed code and configuration that enforce permissions.

Compare the extract with the role inventory. Validate source coverage, filters and counts. Resolve missing, new and obsolete roles. Check which resources an enterprise review actually covered and review any gaps locally.

### Trace effective permissions

The technical reviewer works with the resource owner to confirm what each role should permit.

1. Follow nested groups, inherited grants and applicable restrictions to determine what the role allows on each resource.
2. Compare effective capabilities with the approved purpose. Identify administrative functions, direct writes and routes around application restrictions.
3. Test conflicting capabilities within a role and across permitted combinations. Provide conflicting combinations to AM-03 for review of actual user assignments and to CM-03 where applicable.
4. Record a decision to retain, revise, restrict assignment or retire each role. Document the reason and affected resources.

!!! example "Check the underlying resource"
    A reporting role appears read-only in the application. An inherited storage group permits changes to the underlying files. Trace the grant to its source and determine whether the role needs it.

### Confirm changes

The role owner evaluates affected users and workloads before changing a shared role. Apply changes through established change management, verify effective permissions at the source and update descriptions. Where a conflict remains, document approved mitigation, ownership and any time-limited exemption. Track outstanding actions and retain dated reviewer sign-off.

## Evidence Expectations

Retain records demonstrating that the review covered the complete role and permission population, evaluated effective permissions against intended functions and applicable segregation requirements, and addressed identified issues.

### Design Evidence

Maintain current documentation describing:

- The applicable technology layers, access paths and sources of role and permission information.
- Role definitions, intended functions and approval authorities.
- Effective permission mappings, including applicable inherited permissions and conflicting capabilities.
- Review responsibilities, timing and coverage, including any enterprise process relied upon.

### Execution Evidence

Retain the raw role, group and permission population obtained from the applicable source systems, including the extract parameters and evidence supporting its completeness and accuracy.

Retain records identifying:

- The intended function and effective permissions evaluated for each role, supported by source-system configurations, permission mappings or deployed application code and configuration, as applicable.
- The reviewer's assessment of whether those permissions are appropriate, including applicable inherited permissions, access restrictions and conflicting capabilities.
- The reviewer's conclusion for each role, the completed review, the reviewer's identity and the date of sign-off.
- Any required changes, assignment restrictions or other mitigating controls, with evidence of implementation and confirmation at the source where applicable.
- Approved exceptions and outstanding actions, including applicable review or expiration dates.

Management may leverage existing records where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## Common Implementation Gaps

- Group or role names are reviewed without evaluating the permissions behind them.
- Inherited permissions, nested groups or access to underlying resources are omitted.
- Predefined or custom roles are excluded without justification.
- Role descriptions do not explain the access capabilities assigned.
- Application role definitions are reviewed without validating the code and configuration implemented in production.
- Conflicting capabilities within roles or across role combinations are not identified.
- Role changes bypass change management or are not reflected in existing role definitions.
- Obsolete or unnecessary roles remain available for assignment.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [AM-01 — Access Provisioning](Access_Provisioning_and_Authorization.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-05 and AM-06 — Non-Human Identity Management and Review](Non_Human_Identity_Management.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
- [CM-03 — Change Segregation of Duties](../change-and-configuration/Change_Segregation_of_Duties.md)
