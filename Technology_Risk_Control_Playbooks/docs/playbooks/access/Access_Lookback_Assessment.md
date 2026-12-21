# Access Lookback Assessment

**Supporting guidance for [AM-02 — Access Deprovisioning](Access_Removal.md)**

Use this assessment when management discovers late, incomplete or potentially missed access removal. It helps the reviewer decide whether to examine activity, how far to go and what to retain. Apply any stricter firmwide requirements.

!!! warning "Address the access first"
    Remove or restrict inappropriate access promptly. Preserve relevant records and escalate suspected unauthorized activity through established [incident procedures](../operations-and-resilience/Incident_Management.md) without waiting for the assessment to finish.

## Choose the level of review

Start at the top and follow the first applicable decision. Assess each affected access path. If several paths share the same facts and evidence, document them together.

| Decision | Yes | No |
|---|---|---|
| Did all required removals take effect on time? | Stop at **Timely removal**. | Assess the access that remained. |
| Can you demonstrate that the remaining access presented no meaningful exposure? | Document an **Administrative exception**. | Perform a **Limited lookback**. |
| Did the limited lookback identify relevant activity? | Perform a **Detailed lookback**. | Close the activity review if the records cover the full exposure. |

If evidence cannot support a decision, follow [Insufficient evidence](#insufficient-evidence). A late removal remains a control exception even when the review identifies no misuse.

## Establish the exposure period

1. Identify the individual, associated accounts, affected resources and permissions that should have ended. For lifecycle-based events, retain the effective date and notification date separately.
2. Determine the required removal deadline under the applicable firmwide requirement. Record when authorization ended if that differs from the deadline.
3. For each path, determine when the person actually lost the ability to exercise the permission. Consider existing sessions, alternate accounts, inherited grants and tokens. Use consistent time zones.
4. Review the interval from the missed deadline through effective removal. Include any earlier period of suspected unauthorized use. If access remains active, document the interim cutoff and extend the assessment through containment.

For a transfer, compare the former and current responsibilities. Focus on permissions the individual should have lost. A login to an application the employee still needs does not by itself demonstrate inappropriate use.

## Perform and document the assessment

???+ example "Timely removal — stop after confirming completion"
    Compare the applicable deadline with target-system timestamps or reliable automated confirmation for every affected path. Retain the event, deadline and results.

    **Example.** The platform revoked access before the deadline. An administrator closed the ticket the next morning. Assess removal timing using the platform record.

    No late-removal lookback is necessary. Investigate any separate indication of unauthorized use under the applicable process.

??? example "Administrative exception — document why activity review is unnecessary"
    Establish what the person could actually view, export, change, approve or execute throughout the exposure period. Consider data sensitivity and the potential effect on business operations.

    Possible examples include a residual group with no effective permissions, a retired resource with no accessible data, or read-only access limited to publicly available information.

    Retain the permission mapping, resource classification or other evidence supporting the conclusion. For upstream disablement, demonstrate that no alternate login, active session or token remained usable.

    **Read-only access alone is insufficient.** Viewing or exporting customer data, confidential reports or proprietary information can cause harm. If meaningful exposure was possible, proceed to a limited lookback.

??? example "Limited lookback — determine whether the retained access was used"
    1. Identify records capable of showing use of the affected permissions. Consider application activity, database queries, downloads, administrative actions and session records.
    2. Verify that logging covered the relevant actions, accounts, resources and full period. Check retention, collection gaps, time zones and filters. Validate the extract against source counts or another reliable source where available.
    3. Search all relevant identifiers, including alternate accounts. Include sessions established before the exposure period. Retain the search parameters, results and coverage checks.
    4. If reliable records show no relevant activity, document that conclusion and close the activity review. If activity occurred or its purpose is unclear, proceed to a detailed lookback.

    A search returning zero logins cannot rule out activity through an existing session.

??? example "Detailed lookback — assess the activity and its impact"
    1. Identify the actions performed, timestamps, resources, affected data and actor. Distinguish activity permitted by the current role from use of the retained access.
    2. Compare relevant activity with approved responsibilities, requests and change records. Ask the application or business owner to validate the business purpose where needed.
    3. Assess potential disclosure, modification, unauthorized processing, disruption or impact on reporting. Document what happened and what remains uncertain.
    4. Escalate unauthorized or unexplained activity through established channels. Record corrective actions, owners and follow-up dates. Retain the reviewer's conclusion and supporting records.

    **Example.** A transferred employee still needs reporting access but retained approval privileges. Review approval events and changes to approval settings. Distinguish those actions from ordinary report viewing.

## Insufficient evidence

If records are missing or incomplete, identify the affected period, permissions and activities. Seek alternate evidence such as application history, database records or downstream transaction reports. Escalate unresolved limitations to the accountable owner and Technology Risk for disposition. Record what remains unknown and who owns follow-up. Do not conclude that no activity occurred solely because logs are unavailable.

## Record the conclusion

Use the existing ticket or assessment record. Include the reviewer and date, event and deadline, actual removal time, affected access, exposure period, review outcome, rationale, supporting references and outstanding actions. Retain the evidence under firmwide retention requirements.

**Example conclusion.** A transfer left the former role's approval permission active for two business days beyond the deadline. The reviewer verified that the application captured all approval events for the period and searched both linked user IDs. No approvals were recorded for either ID. The administrator removed the permission and confirmed the change at the source. The late removal remains recorded as an exception.
