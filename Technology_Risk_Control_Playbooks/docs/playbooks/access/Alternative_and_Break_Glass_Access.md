# Emergency and Break-Glass Access

**Control ID:** AM-04  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management restricts emergency and out-of-band privileged access to authorized individuals and approved use cases. Management monitors and independently reviews the associated activity to confirm its authorization and appropriateness.

This control applies to emergency and privileged access mechanisms that bypass standard access workflows, including break-glass accounts, out-of-band privileged access and alternative authentication mechanisms across applicable technology layers. Routine administrative access through approved standard workflows is not subject to this control.

Production changes made through these paths are subject to [CM-02 — Production Change Monitoring](../change-and-configuration/Unauthorized_Change_Detection.md). Emergency production changes are also subject to [CM-04 — Emergency Change Management](../change-and-configuration/Emergency_Change_Management.md).

Management may leverage existing firmwide processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## 2. Control Design

Management should address the following when establishing or evaluating emergency access.

| Design Consideration | Practice |
|---|---|
| Authorized Use | Define the circumstances in which emergency or out-of-band privileged access may be used, who may authorize it and the permitted access paths. Apply the authorization requirements of the approved emergency access process. |
| Access Restrictions | Restrict the ability to invoke emergency access mechanisms to authorized individuals. Limit persistent access to emergency accounts and their credentials in accordance with firmwide requirements. |
| Credential Handling | Apply firmwide credential protection, vaulting and checkout authorization requirements. Record credential retrieval and rotate reusable emergency credentials following use where required by applicable standards or the approved credential management process. |
| Attribution | Maintain records that associate each use of an emergency or shared identity with the individual who performed the activity. |
| Activity Records | Identify reliable authentication and activity records that capture actual access and actions performed across all applicable access paths. Credential checkout records alone do not demonstrate actual use. |
| Access Removal | Define how temporary or elevated access ends when its authorized use concludes, and how management confirms that the access has been removed or expired. |
| Review | Assign a reviewer independent of the individual who used the access. Establish how each use is identified and reviewed, with review timing in accordance with firmwide requirements. |
| Exception Management | Identify unauthorized, unexplained or unrecorded emergency access, assess the associated exposure and remediate in accordance with firmwide requirements. Escalate suspected unauthorized activity through established incident procedures. |

## 3. Control Execution

The following activities illustrate how the control can be performed using existing approved processes.

1. Document the justification and authorization for emergency or out-of-band privileged access under the approved emergency access process, including the applicable approval timing.
2. Capture the actual access event, the individual who used the access, the identity and resource accessed, the time of access and the activity performed. Record the end of the session where supported.
3. End temporary or elevated access when its authorized use concludes and confirm that access has been removed or expired. Rotate reusable emergency credentials where required.
4. Independently review each actual use against its authorization and justification. Determine whether the activity performed was consistent with the approved purpose and investigate unexplained or unauthorized access or activity.
5. Confirm that associated production changes are addressed under CM-02 and, where applicable, CM-04. Leverage existing change records and review results rather than duplicating the change management control.
6. Document the review conclusion and the resolution or approved disposition of identified exceptions. Track outstanding actions in accordance with firmwide requirements.

Use of emergency access in accordance with the approved process is not itself an exception. Routine use of emergency access to circumvent established workflows is not an approved emergency use.

## 4. Evidence Expectations

Retain records demonstrating that emergency and out-of-band privileged access is authorized, attributable to an individual, independently reviewed and appropriately concluded.

### Control Design

Maintain current documentation describing:

- Approved emergency access procedures, authorized use cases and applicable access paths.
- Who may authorize, invoke and independently review emergency access, including the applicable timeframes.
- The authentication and activity records relied upon and the access paths they cover.
- How individual accountability, access removal and applicable credential protection and rotation requirements are addressed.

### Control Execution

Maintain system-generated records of actual emergency and out-of-band privileged access across all applicable access paths. Management should be able to produce the raw population of access activity for a specified assessment period, with evidence that it is complete and accurate.

For each use, retain records identifying:

- The justification, authorization and applicable approval date and time.
- The individual who used the access, the identity and resource accessed, the scope and the time of access, including session end where supported.
- The activity performed, supported by reliable system-generated records.
- The removal or expiry of temporary access and credential rotation, where applicable.
- The independent reviewer's conclusion and review date, including the assessment of whether actual activity was consistent with the authorized purpose.
- The investigation and resolution of identified exceptions.
- Related production change records or reviews under CM-02 and CM-04, where applicable.

Management may leverage existing IAM, credential management, activity monitoring and change management records where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence.

Passwords, secrets, tokens and private keys must not be retained in control evidence. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Emergency access usage is not captured in authentication or activity records.
- Credential checkout records are relied upon without evidence of actual access or activity.
- Use of a shared or emergency identity cannot be attributed to an individual.
- The review omits an alternative or nonstandard access path.
- The reviewer confirms that access was authorized but does not assess the activity performed.
- Temporary or elevated access remains active after its authorized use concludes.
- Reusable emergency credentials are not rotated where required.
- Emergency access is used to bypass standard processes for routine work.

## Related Controls

- [AM-01 — Access Provisioning](Access_Provisioning_and_Authorization.md)
- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [CM-02 — Production Change Monitoring](../change-and-configuration/Unauthorized_Change_Detection.md)
- [CM-04 — Emergency Change Management](../change-and-configuration/Emergency_Change_Management.md)
- [OP-06 — Incident Management](../operations-and-resilience/Incident_Management.md)
- [SEC-03 — Secrets and Credential Protection](../data-and-security/Secrets_and_Credential_Protection.md)
