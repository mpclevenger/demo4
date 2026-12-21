# Access Deprovisioning

**Control ID:** AM-02  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management removes or adjusts access when lifecycle-based events change an individual’s responsibilities or end employment. Management also removes temporary or otherwise unnecessary access when authorization ends.

This control applies to user access across all applicable technology layers and access paths, including privileged and administrative entitlements. It covers terminations, transfers, temporary access expirations and other requests for access removal or modification, including requests initiated under AM-01. This process also covers non-human identities identified for retirement, including through [AM-08](Non_Human_Identity_Management.md).

Management may leverage existing firmwide processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## Control Design

Management should address the following when establishing or evaluating access deprovisioning.

| Design Consideration | Practice |
|---|---|
| Access Paths | Identify all mechanisms through which access is held, including enterprise IAM, directory groups, native accounts and locally managed entitlements, and how access is removed or adjusted on each. |
| Notification | Identify authoritative sources of termination, transfer, temporary access expiry and other access removal notifications. Confirm that notifications reach the teams responsible for removal. |
| Timing | Apply firmwide access removal and modification timeframes. Identify the applicable triggering event, effective date and notification date, and establish responsibility for timely removal and escalation of delays. |
| Transfers | Identify access associated with the individual's previous responsibilities and remove or adjust entitlements that are no longer required. |
| Temporary Access | Establish automatic expiry or a process that removes temporary access by its approved expiration date. |
| Coverage | Include privileged, direct, inherited and delegated access that existing enterprise workflows do not remove. |
| Exception Management | Identify incomplete, late or missed removals. Assess associated exposure, using the Access Lookback Assessment to determine whether activity review is necessary, and remediate in accordance with firmwide requirements. |

## Control Execution

### Identify the removal trigger

The team receiving the notification records the individual, effective date, notification date and applicable deadline. Use the authoritative event record and firmwide timing rules. A late notification does not automatically reset the deadline.

**Lifecycle-based events**

| Event | What to confirm |
|---|---|
| Termination | The responsible team identifies all accounts and access paths associated with the individual. Include separate administrator accounts, local access, group memberships and active sessions. Remove all access within the required timeframe. |
| Transfer or change in responsibilities | The receiving manager confirms the individual's new responsibilities. The application owner or delegate compares existing permissions with the new duties and identifies what to remove, reduce or retain. Document the basis for retained access. Route new grants through AM-01. |

**Other removal triggers**

| Trigger | What to confirm |
|---|---|
| Temporary access expires | Confirm that the permission expires by the approved date and time. If an extension is necessary, obtain approval before the existing authorization expires. |
| Eligibility ends | Identify access granted through the former eligibility rule. Confirm that the assignment ends and check for other paths that still provide it. |
| Requested removal or review finding | Use the approved request or review decision to identify the affected entitlements and required completion date. Return confirmation to the originating reviewer where applicable. |

### Remove access and verify completion

Choose the method that actually removes each entitlement. A single lifecycle-based event may require several methods.

=== "Automated removal"

    1. The IAM or integration team confirms that the workflow covers the relevant event, account and target entitlement.
    2. The workflow revokes or adjusts the access. The responsible team monitors rejected, incomplete and failed transactions and investigates discrepancies.
    3. Rely on automated confirmation when the validated integration demonstrates that access ended at the target. If it only confirms submission, use target records or a reliable comparison to detect remaining access.

    Validate the integration before use and after material changes. Test that access ends as intended and failures reach the responsible team. Manage configuration changes through established change procedures. Successful removals covered by these checks require no separate manual sign-off.

=== "SailPoint fulfillment task"

    1. The assigned administrator opens the SailPoint task and checks the individual, target account, entitlement and deadline against the removal instruction.
    2. Remove or adjust the permission in the target system. Check whether another group or direct assignment still grants the same access.
    3. Verify the result at the target. Record the actual completion time and link the supporting record before closing the task. Escalate any outstanding access.

=== "Manual removal"

    1. The responsible team records the lifecycle-based event or other removal instruction in the approved ticketing process and assigns it to the administrator responsible for each access path.
    2. The administrator removes or adjusts the identified access. Address applicable local accounts, delegated rights, active sessions and individual tokens.
    3. Check the remaining effective permissions at the target. Record the actual completion time and supporting evidence for each affected resource. Track unresolved items through completion.

### Retire non-human identities

The owner identifies dependent workloads, jobs and pipelines and coordinates their transition. The administrator removes permissions, disables the identity and revokes credentials and tokens. Confirm that alternate authentication paths no longer work and that dependent services remain operational. Update the inventory and retain the retirement authorization, timestamps and verification results.

### Check timing and resolve exceptions

Compare the actual removal time on each path with the applicable deadline. A closed ticket or disabled directory account alone cannot establish that all access ended.

!!! warning "Late, incomplete or missed removal"
    Restrict remaining access promptly and follow the [Access Lookback Assessment](Access_Lookback_Assessment.md). Document the basis for stopping at an administrative exception or review relevant activity. Read-only access alone does not justify skipping a lookback.

Record the reason for the delay, corrective action and confirmed result. Track outstanding actions and escalate suspected unauthorized activity through established incident procedures.

## Evidence Expectations

Retain documentation and records demonstrating applicable access removal requirements, timely execution across relevant access paths and resolution of identified exceptions.

### Design Evidence

Maintain current documentation describing:

- Removal procedures, triggering events and applicable timeframes.
- Authoritative notification sources and the teams responsible for acting on them.
- The access paths identified and the removal process covering each.
- The process for removing temporary access at expiration and adjusting access after transfers.
- Configuration of any automated workflow relied upon in place of manual confirmation.

### Execution Evidence

For automated removals, retain integration test results, monitoring records and exception resolution. Existing system records can support individual removals without separate manual evidence packages.

Management should be able to produce complete and accurate source-system populations of events that require access removal or adjustment for a specified assessment period, including terminations, transfers, temporary access expirations and other applicable removal requests. Retain supporting information used to validate the sources, extraction and population coverage.

For each applicable removal or modification, retain records identifying:

- The affected individual and reason for access removal or modification.
- The applicable triggering event, effective date and notification date.
- The entitlements removed or modified and applicable resource or environment.
- The date and time of actual removal or modification.
- Confirmation that the change took effect at the target.
- Applicable temporary access expiration dates.
- Investigation and resolution or approved disposition of identified exceptions, including any late-access exposure assessment.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements. The ability to produce reliable event populations supports assessment. It does not establish a separate recurring reconciliation control under AM-02.

## Common Implementation Gaps

- Account disablement is relied upon while direct or local access remains.
- Removal workflows do not cover native or locally managed entitlements.
- Terminations, transfers or other applicable removal events are missing from the population used to assess execution.
- The effective date of removal is not recorded.
- Removal timeliness is measured against a date inconsistent with firmwide requirements.
- Access from a previous role accumulates after a transfer.
- Temporary access has no expiry mechanism.
- Removal requests are marked complete without evidence of successful execution at the target.
- Teams dismiss late removals without assessing the effective permissions retained.

Management addresses identified gaps in accordance with established firmwide processes.

## Related Controls

- [AM-01 — Access Provisioning](Access_Provisioning_and_Authorization.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-05 — Password Management Review](Password_Management_Review.md)
- [OP-06 — Incident Management](../operations-and-resilience/Incident_Management.md)
