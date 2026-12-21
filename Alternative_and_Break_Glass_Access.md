# Emergency and Break-Glass Access

**Control ID:** AM-04  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management restricts emergency and out-of-band privileged access to authorized individuals and approved use cases. Management monitors and independently reviews the associated activity to confirm its authorization and appropriateness.

This control applies to emergency and privileged access mechanisms that bypass standard access workflows, including break-glass accounts, out-of-band privileged access and alternative authentication mechanisms across applicable technology layers. Routine administrative access through approved standard workflows is not subject to this control.

Production changes made through these paths are subject to [CM-02 — Production Change Monitoring](../change-and-configuration/Unauthorized_Change_Detection.md). Emergency production changes are also subject to [CM-04 — Emergency Change Management](../change-and-configuration/Emergency_Change_Management.md).

Management may leverage existing firmwide processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## Control Design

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

## Control Execution

### Authorize and limit access

The responder records the incident or business need, named user, resource, required privileges and permitted duration. The designated approver confirms that the emergency procedure applies and authorizes use under firmwide requirements. Record the approval time.

=== "Shared emergency account"

    Follow the approved vault checkout process. Record who retrieved the credential and when. Link the checkout to the actual login and session activity. After use, end the session, return the credential and confirm rotation of the reusable credential.

=== "Named elevation or alternate login"

    Record the named account, temporary role, entry path and expiration. Capture the session and actions performed. Remove elevation or confirm expiration and verify that no emergency permissions or sessions remain active.

### Identify every use

The control operator compares actual login and elevation events across all emergency paths with authorizations and checkout records. Investigate a login without a request, a checkout without an attributable session or a session without activity records. Record source coverage and time ranges even when no use occurred.

### Independently review the activity

Within the firmwide review timeframe, a reviewer independent of the user performs the following checks.

1. Match the user, resource, start and end times to the authorization.
2. Compare actions, commands and changes with the stated need. Identify unexplained activity or use beyond the approved window.
3. Trace production changes to CM-02 and emergency changes to CM-04 where applicable. Reference the existing change review.
4. Verify closure of access and applicable credential rotation. Record the conclusion, reviewer and date.

!!! warning "Unexplained activity"
    Restrict remaining access and preserve records. Escalate suspected unauthorized activity through incident procedures. Use the [Access Lookback Assessment](Access_Lookback_Assessment.md) to scope additional investigation. A vault checkout alone cannot establish what occurred.

## Evidence Expectations

Retain records demonstrating that emergency and out-of-band privileged access is authorized, attributable to an individual, independently reviewed and appropriately concluded.

### Design Evidence

Maintain current documentation describing:

- Approved emergency access procedures, authorized use cases and applicable access paths.
- Who may authorize, invoke and independently review emergency access, including the applicable timeframes.
- The authentication and activity records relied upon and the access paths they cover.
- How individual accountability, access removal and applicable credential protection and rotation requirements are addressed.

### Execution Evidence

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

## Common Implementation Gaps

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
