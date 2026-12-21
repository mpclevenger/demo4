# Non-Human Identity Credential Rotation

**Control ID:** AM-07  
**Domain:** Access Management  
**Recommended Frequency:** Semiannual  
**Oversight:** Technology Risk

## Purpose and Applicability

Periodic credential rotation limits the duration for which compromised, disclosed or previously authorized credentials may remain usable.

This control applies to all rotatable credentials associated with non-human identities, including service accounts, service principals, workload identities and deployment identities. Applicable credentials may include passwords, access keys, client secrets, persistent tokens, SSH keys and certificates.

How management satisfies the control depends on the rotation mechanism:

- **Scheduled automated rotation:** Management may leverage CyberArk or another firm-approved automated capability where coverage and successful rotation within applicable intervals are demonstrated. Credential storage in an approved vault, without rotation, does not satisfy this requirement.
- **Checkout-based rotation:** Credentials rotating only on checkout may leverage existing coverage where actual successful rotations occur within the required interval. Management rotates credentials that would otherwise exceed the interval. Overdue rotations are recorded and remediated.
- **Managed service accounts:** Management may leverage existing automated rotation capabilities for identities such as group managed service accounts where configuration and execution demonstrate compliance with applicable requirements.
- **Other credentials:** The responsible team rotates all remaining applicable credentials at intervals not exceeding six months, or sooner where firmwide requirements prescribe a shorter interval.

Identities without persistent credentials requiring rotation, such as identities authenticating exclusively through short-lived, automatically issued credentials, fall outside this control. Confirm that supporting persistent credentials do not remain outside coverage. Document the basis for coverage conclusions and exclusions.

Cybersecurity retains responsibility for credential protection standards. Management remains responsible for implementing applicable rotation requirements.

## Control Design

Management should address the following when establishing or evaluating credential rotation.

| Design Consideration | Practice |
|---|---|
| Population | Identify applicable non-human identities and their rotatable credentials across all relevant technology layers, leveraging the inventory maintained under AM-01 and AM-02. |
| Existing Coverage | Identify credentials covered by CyberArk, Active Directory managed rotation or another firm-approved automated rotation control. Confirm that rotation is enabled, the applicable interval meets requirements, and successful execution and failure handling are demonstrable. |
| Rotation Schedule | Rotate credentials outside established coverage at intervals not exceeding six months, or sooner where firmwide requirements prescribe a shorter interval. Establish each due date from the last successful rotation or, where no rotation has occurred, the initial issuance date. |
| Due Date Tracking | Track applicable credential due dates and review upcoming deadlines frequently enough to identify and address impending overdue rotations. A monthly review is recommended. |
| Ownership | Identify accountable identity owners and the personnel or controlled automation responsible for rotation. |
| Dependencies | Identify applications, workloads, pipelines and other consumers that depend on credentials. Plan rotations using established change procedures where applicable to minimize service disruption. |
| Validation | Confirm successful rotation at the target, continued operation of authorized consumers and invalidation of the previous credential. Manage any necessary transition in accordance with firmwide requirements. |
| Exception Management | Identify unsuccessful or overdue rotations, assess the associated risk and remediate in accordance with applicable firmwide requirements. Refer suspected credential compromise through established incident response processes. |

## Control Execution

### Determine coverage and due dates

The owner compares the non-human identity inventory with credential metadata from the target systems and approved vaults. Match each credential separately, including multiple keys for one identity. Document exclusions for identities without persistent credentials.

Calculate each due date from the last successful rotation or initial issuance. Apply the shorter of six months and any stricter firmwide interval. Escalate unknown dates and investigate promptly. Never reset the clock based on an attempted rotation.

=== "Managed rotation"

    Confirm that CyberArk, Active Directory or another approved service manages the specific credential. Check the interval, successful execution and failure alerts. Reference existing records without repeating the rotation. Investigate coverage gaps and arrange rotation before the deadline.

=== "Rotation on checkout"

    Check the last successful change at the target. A checkout record alone cannot establish rotation. Schedule a separate rotation before the deadline if no checkout triggers one in time.

=== "Team-managed rotation"

    1. Identify affected consumers and coordinate the change with workload owners. Follow applicable change procedures.
    2. Rotate the credential using approved mechanisms and update authorized consumers.
    3. Confirm successful authentication and workload operation. Disable the old credential and verify invalidation at the target.
    4. Record the successful date and next due date against the credential identifier.

### Address failed or overdue rotations

The responsible team investigates the failure, determines whether the prior credential remains usable and assesses service impact. Escalate exposure and disruption under established procedures. Confirm successful rotation, consumer recovery and prior credential invalidation before closing the issue.

!!! warning "Retain metadata only"
    Keep identifiers, timestamps and status records. Exclude passwords, tokens, private keys and secret values from exports, screenshots and tickets.

## Evidence Expectations

Retain documentation and records that demonstrate credential coverage and timely, successful rotation.

### Design Evidence

Maintain current documentation describing:

- The non-human identity and credential population, including accountable owners.
- Credentials covered by established automated rotation controls and the basis for those conclusions.
- The applicable rotation intervals and personnel or automation responsible for credentials outside existing coverage.
- The approach for tracking due dates, validating successful rotation and invalidation of previous credentials, and addressing unsuccessful or overdue rotations.

### Execution Evidence

Retain records identifying:

- The complete and accurate population of applicable credentials, including identifiers, accountable owners and supporting source-system records. Document the extraction and validation performed.
- Coverage conclusions and exclusions, including supporting evidence.
- The credential or identity identifier, last successful rotation date, applicable interval and next due date.
- Evidence of timely, successful rotation at the target, applicable consumer validation and invalidation of the previous credential.
- Overdue or unsuccessful rotations, the investigation performed and resolution or approved disposition.

For credentials covered by an existing automated rotation control, retain or reference system-generated records demonstrating applicable coverage, configured rotation requirements, successful rotation and handling of identified failures. Retain supporting information sufficient to validate the source, extraction date and reliability of the records.

Management may leverage existing records without duplicating enterprise evidence. A source-system export, report parameters or supporting screenshots may demonstrate evidence provenance where appropriate.

Do not retain actual passwords, secrets, tokens, private keys or other sensitive credential values in control evidence. Retain evidence in accordance with firmwide requirements.

## Common Implementation Gaps

- Credentials are vaulted but automatic rotation is not enabled.
- Credentials rotate only on checkout and have not successfully rotated within the required interval.
- Existing automated rotation coverage is assumed rather than demonstrated.
- Local, deployment or workload credentials are omitted from the population.
- Rotation schedules use attempted rather than successful rotation dates.
- Overdue or unsuccessful automated rotations remain unresolved.
- Previous credentials remain usable after rotation.
- Rotation disrupts dependent workloads or leaves authorized consumers using outdated credentials.
- Evidence contains sensitive credential values.

Management addresses identified gaps in accordance with established firmwide processes.

## Related Controls

- [AM-05 — Password Management Review](Password_Management_Review.md)
- [AM-08 — Non-Human Identity Review](Non_Human_Identity_Management.md)
- [AM-02 — Access Deprovisioning](Access_Removal.md)
- [CM-01 — Production Change Management](../change-and-configuration/Production_Change_Management.md)
- [SEC-03 — Secrets and Credential Protection](../data-and-security/Secrets_and_Credential_Protection.md)
