# Incident Management

**Control ID:** OP-06  
**Domain:** Technology Operations  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management records, assesses, prioritizes, escalates and resolves technology incidents in accordance with firmwide requirements. Management confirms service restoration, evaluates remaining impacts and tracks applicable follow-up actions.

Apply firmwide incident reporting criteria to events identified through monitoring, processing exceptions, user reports and other applicable channels. An automated retry that restores processing within the required window may need no incident record if the event falls outside those criteria.

Cybersecurity leads security incident response under firmwide procedures. Coordinate operational recovery with Cybersecurity where responsibilities overlap.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Reporting and Classification | Identify how qualifying events reach the incident management system. Apply firmwide severity criteria based on actual or anticipated impact. |
| Ownership | Identify the team responsible for coordination and the platform, application, vendor or business contacts needed to assess impact and restore service. |
| Escalation and Communication | Use established escalation routes, timeframes and stakeholder notification requirements. Reassess severity when the impact changes. |
| Recovery and Closure | Define how teams confirm service and processing recovery, evaluate downstream effects and meet firmwide closure criteria. |
| Follow-up | Identify where teams track outstanding work and how they refer qualifying incidents to OP-07 for root cause investigation. |

## 3. Control Execution

1. Record the qualifying incident, affected resources and known impact. Assign ownership and classify severity under firmwide criteria.
2. Investigate the disruption with affected teams. Evaluate dependencies, business operations, interrupted processing and potential data integrity issues. Escalate and communicate updates as required.
3. Restore service and verify that affected functions work as expected. Ask downstream teams to confirm whether processing, transactions or outputs require further attention.
4. Resolve impacts required for closure. Where firmwide procedures permit work to continue after closure, document remaining actions, owners, target dates and tracking references.
5. Record the resolution and closure decision. Refer incidents meeting firmwide problem management criteria to OP-07 and track assigned actions through completion.

For example, after an overnight outage, the application may respond while a scheduled job remains incomplete. Confirm whether the job needs to resume, whether downstream reports were affected and who will validate corrected results before relying on them.

## 4. Evidence Expectations

### Control Design

Reference the firmwide incident procedures, severity criteria, escalation and communication routes, shared responsibilities and closure requirements. Identify how monitoring and reporting channels feed the incident process.

### Control Execution

Retain or reference the incident population from the authoritative system for the assessment period. Keep the extraction date, reporting period, filters, counts and checks supporting completeness and accuracy. Include incidents still open where relevant to the assessment.

The incident listing shows recorded incidents. To demonstrate that qualifying events reach the process, retain available links between source events and incident records, such as a monitoring alert and its associated incident. A separate recurring reconciliation of every alert is unnecessary.

For each incident, retain applicable records showing:

- The description, affected services, severity, impact assessment and assigned owner.
- When teams identified, reported, assigned, escalated, restored and closed the incident, including any changes in severity.
- Investigation results, coordination with affected teams and stakeholder communications.
- Recovery results, downstream impact assessments and any reprocessing or validation performed.
- The closure decision, remaining actions, accountable owners and related problem records where applicable.

Use existing records where they demonstrate the requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Qualifying events remain in monitoring queues without an incident record.
- Shared platform and application teams each assume the other owns the response.
- Severity and notifications remain unchanged after the impact expands.
- Teams close an incident after a restart without checking interrupted processing.
- Remaining actions have no owner or tracking reference.
- Significant or recurring incidents meeting referral criteria never reach problem management.

## Related Controls

- [OP-02 — Job and Workflow Monitoring](Automated_Job_and_Workload_Monitoring.md)
- [OP-03 — Service Health and Availability Monitoring](Platform_Health_and_Availability_Monitoring.md)
- [OP-07 — Problem Management](Problem_Management.md)
