# Roles-to-Permissions Review

**Control ID:** AM-07  
**Domain:** Access Management  
**Recommended Frequency:** Annual  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management periodically reviews roles, groups and their effective permissions to confirm that access capabilities remain consistent with their intended functions, least privilege and applicable segregation of duties requirements.

This control applies to standard and custom roles, groups, permission sets and inherited permissions across all applicable technology layers and access paths, including access to underlying resources that may bypass application or platform-level restrictions.

The review evaluates the permissions associated with roles and groups, rather than whether individual users or non-human identities should retain their assigned access. Those assessments are addressed under AM-03 and AM-06, respectively. Conflicting development and production implementation access for in-house developed applications is addressed under CM-03.

Management may leverage existing firmwide processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## 2. Control Design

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

## 3. Control Execution

The following activities illustrate how the control can be performed using existing approved processes.

1. Obtain a complete and accurate population of roles, groups, permission sets and associated permissions from the applicable source systems across all identified technology layers and access paths.
2. Compare the source information with existing role definitions and permission mappings. Investigate missing, new or obsolete roles and update documentation as necessary.
3. Evaluate each role's effective permissions against its intended function and least privilege. Consider inherited permissions, nested groups, applicable restrictions and explicit denials, conflicting capabilities within roles or across role combinations, and access to underlying resources that may bypass established restrictions. For in-house developed applications, use the deployed code and configuration to evaluate the permissions actually implemented.
4. Document the reviewer's conclusion for each role and any changes, assignment restrictions or mitigation required. Communicate relevant role mappings and conflicting capabilities to the owners of related access and segregation of duties controls.
5. Complete required changes through established change management processes and confirm that the changes took effect at the source. Where permissions cannot be changed, assess alternative controls or assignment restrictions and obtain approval for any exceptions in accordance with firmwide requirements.
6. Update existing role definitions and permission mappings, track outstanding actions to resolution and retain the completed review and reviewer sign-off.

The annual review does not replace change management requirements for changes to roles and permissions between reviews. Assessment of actual role assignments and user-level combinations is performed under the applicable access or segregation of duties control.

## 4. Evidence Expectations

Retain records demonstrating that the review covered the complete role and permission population, evaluated effective permissions against intended functions and applicable segregation requirements, and addressed identified issues.

### Control Design

Maintain current documentation describing:

- The applicable technology layers, access paths and sources of role and permission information.
- Role definitions, intended functions and approval authorities.
- Effective permission mappings, including applicable inherited permissions and conflicting capabilities.
- Review responsibilities, timing and coverage, including any enterprise process relied upon.

### Control Execution

Retain the raw role, group and permission population obtained from the applicable source systems, including the extract parameters and evidence supporting its completeness and accuracy.

Retain records identifying:

- The intended function and effective permissions evaluated for each role, supported by source-system configurations, permission mappings or deployed application code and configuration, as applicable.
- The reviewer's assessment of whether those permissions are appropriate, including applicable inherited permissions, access restrictions and conflicting capabilities.
- The reviewer's conclusion for each role, the completed review, the reviewer's identity and the date of sign-off.
- Any required changes, assignment restrictions or other mitigating controls, with evidence of implementation and confirmation at the source where applicable.
- Approved exceptions and outstanding actions, including applicable review or expiration dates.

Management may leverage existing records where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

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
