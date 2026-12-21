# Access Deprovisioning

**Control ID:** AM-02  
**Domain:** Access Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management removes or adjusts access in a timely manner when individuals terminate employment, change responsibilities or no longer require previously authorized access.

This control applies to user access across all applicable technology layers and access paths, including privileged and administrative entitlements. It covers terminations, transfers, temporary access expirations and other requests for access removal or modification, including requests initiated under AM-01. Retirement of non-human identities is initiated under [AM-05](Non_Human_Identity_Management.md); management applies established access removal processes where applicable.

Management may leverage existing firmwide processes where they address the applicable control requirements. Management should confirm that each identified access path is covered by the process relied upon and address any path that is not.

## 2. Control Design

Management should address the following when establishing or evaluating access deprovisioning.

| Design Consideration | Practice |
|---|---|
| Access Paths | Identify all mechanisms through which access is held, including enterprise IAM, directory groups, native accounts and locally managed entitlements, and how access is removed or adjusted on each. |
| Notification | Identify authoritative sources of termination, transfer, temporary access expiry and other access removal notifications. Confirm that notifications reach the teams responsible for removal. |
| Timing | Apply firmwide access removal and modification timeframes. Identify the applicable triggering event, effective date and notification date, and establish responsibility for timely removal and escalation of delays. |
| Transfers | Identify access associated with the individual's previous responsibilities and remove or adjust entitlements that are no longer required. |
| Temporary Access | Establish automatic expiry or a process that removes temporary access by its approved expiration date. |
| Coverage | Include privileged, direct, inherited and delegated access that existing enterprise workflows do not remove. |
| Exception Management | Identify incomplete, late or missed removals. Assess associated exposure, including whether access was exercised after the required removal deadline, and remediate in accordance with firmwide requirements. |

## 3. Control Execution

The following activities illustrate how the control can be performed using existing approved processes.

1. Receive or identify the applicable termination, transfer, expiration or other removal trigger. Identify the affected individual, relevant dates and entitlements across applicable access paths.
2. Remove or adjust access within the applicable timeframe, including access retained from a previous role that the new role does not require.
3. Confirm that the change took effect at the target, or through reliable workflow records demonstrating the actual change.
4. Investigate incomplete, late or missed removals and residual access. Assess associated exposure, including use of access after the required removal deadline, using available reliable activity records. Document evidence limitations where applicable. Escalate suspected unauthorized activity through established incident procedures.
5. Document the actual removal or modification date and the resolution or approved disposition of identified exceptions. Track outstanding actions in accordance with firmwide requirements.

A separate manual confirmation is not necessary where an automated workflow removes access and reliably confirms successful removal, provided the workflow configuration is documented and changes to it follow established change management requirements.

## 4. Evidence Expectations

Retain documentation and records demonstrating applicable access removal requirements, timely execution across relevant access paths and resolution of identified exceptions.

### Control Design

Maintain current documentation describing:

- Removal procedures, triggering events and applicable timeframes.
- Authoritative notification sources and the teams responsible for acting on them.
- The access paths identified and the removal process covering each.
- The process for removing temporary access at expiration and adjusting access after transfers.
- Configuration of any automated workflow relied upon in place of manual confirmation.

### Control Execution

Management should be able to produce complete and accurate source-system populations of events that require access removal or adjustment for a specified assessment period, including terminations, transfers, temporary access expirations and other applicable removal requests. Retain supporting information used to validate the sources, extraction and population coverage.

For each applicable removal or modification, retain records identifying:

- The affected individual and reason for access removal or modification.
- The applicable triggering event, effective date and notification date.
- The entitlements removed or modified and applicable resource or environment.
- The date and time of actual removal or modification.
- Confirmation that the change took effect at the target.
- Applicable temporary access expiration dates.
- Investigation and resolution or approved disposition of identified exceptions, including any late-access exposure assessment.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements. The ability to produce reliable event populations supports assessment; it does not establish a separate recurring reconciliation control under AM-02.

## 5. Common Implementation Gaps

- Account disablement is relied upon while direct or local access remains.
- Removal workflows do not cover native or locally managed entitlements.
- Terminations, transfers or other applicable removal events are missing from the population used to assess execution.
- The effective date of removal is not recorded.
- Removal timeliness is measured against a date inconsistent with firmwide requirements.
- Access from a previous role accumulates after a transfer.
- Temporary access has no expiry mechanism.
- Removal requests are marked complete without evidence of successful execution at the target.
- Late removals are not assessed for access use after the required removal deadline.

Management addresses identified gaps in accordance with established firmwide processes.

## Related Controls

- [AM-01 — Access Provisioning](Access_Provisioning_and_Authorization.md)
- [AM-03 — User Access Review](User_Access_Review.md)
- [AM-05 — Non-Human Identity Management](Non_Human_Identity_Management.md)
- [OP-06 — Incident Management](../operations-and-resilience/Incident_Management.md)
