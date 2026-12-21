# Emergency Change Management

**Control ID:** CM-04  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management documents, justifies, authorizes and implements emergency production changes in accordance with firmwide requirements. Designated independent reviewers assess emergency changes following implementation, including their justification, authorization, implementation outcomes and outstanding corrective actions.

This control applies to emergency production changes across all applicable technology layers and change paths, including application code, database objects, infrastructure, configurations, processing logic and deployment pipelines. Emergency changes may follow approved deviations from the normal change process, but remain subject to the applicable firmwide emergency change requirements.

Management leverages existing firmwide emergency change management procedures. Normal and standard changes are addressed under [CM-01](Production_Change_Management.md). Include emergency changes in the actual production change population reconciled under [CM-02](Unauthorized_Change_Detection.md). Where emergency access mechanisms are used to perform a change, the access and its associated activity are addressed under [AM-04](../access/Alternative_and_Break_Glass_Access.md).

## Control Design

Management should address the following when establishing or evaluating emergency change management.

| Design Consideration | Practice |
|---|---|
| Emergency Classification | Apply firmwide emergency change criteria and document the circumstances that justify using the emergency process rather than normal change procedures. Operational convenience, inadequate planning or missed deadlines do not, by themselves, justify emergency classification. |
| Authorization | Identify authorized decision makers and apply the approval and timing requirements of the firmwide emergency change procedure. Document permitted deviations from the normal approval sequence. |
| Impact Assessment | Assess the emergency change's potential impact on services, dependencies, data integrity and applicable controls to the extent practicable under the approved emergency procedure. |
| Testing | Perform testing appropriate to the circumstances and risk of the change, consistent with firmwide requirements. Document any permitted testing limitations or deviations and determine what additional testing is required following implementation. |
| Implementation | Use an authorized change mechanism and retain reliable records of the actual change, affected resources, implementation identity, timing and version or configuration where applicable. |
| Implementation Validation | Confirm that the emergency change achieved its intended outcome. Investigate unsuccessful or unintended changes and apply appropriate recovery arrangements. |
| Retrospective Review | Assign a designated reviewer independent of the individual who performed the change. Define the review timing and criteria in accordance with firmwide requirements. Retrospective approval alone does not demonstrate the appropriateness of a change. |
| Exception Management | Investigate unauthorized or improperly handled changes, assess associated exposure, escalate suspected unauthorized activity through established incident procedures and track corrective actions in accordance with firmwide requirements. |

## Control Execution

### Decide whether emergency treatment applies

The change owner records the service impact, consequence of waiting and reason the normal process cannot meet the need. Use the firmwide emergency criteria. A missed release window alone does not establish an emergency.

The designated decision maker confirms the permitted authorization path. If the procedure allows deferred approval or reduced testing, identify what was deferred, who authorized the deviation and when follow-up is due. Preserve the actual sequence of events.

### Implement and validate the change

1. Document the circumstances, change scope and emergency justification, including why the normal change process could not be followed.
2. Obtain applicable authorization under the approved emergency change procedure. Perform appropriate impact assessment and testing, and document any permitted deviations or limitations.
3. Implement the change through an authorized mechanism and retain records of what was actually changed, by whom or through which automated process, and when.
4. Validate the implementation outcome. Investigate unsuccessful or unintended changes, assess associated impact and apply recovery arrangements where appropriate.
5. Complete the independent retrospective review within the applicable firmwide timeframe, using the criteria below.
6. Document the review conclusion, complete outstanding testing or corrective actions and track any unresolved exceptions in accordance with firmwide requirements. Confirm that the emergency change is included in production change monitoring under CM-02.

### Retrospective Review

The independent reviewer assesses and documents whether:

- The circumstances justified emergency classification under firmwide requirements.
- The applicable authorization requirements, including approval timing, were followed.
- The actual change and affected resources were consistent with the approved or otherwise properly authorized purpose and scope.
- Applicable impact assessment, testing and implementation validation were completed, with any limitations appropriately documented.
- The change achieved its intended outcome and any unintended impacts were investigated.
- Outstanding testing, documentation, risk mitigation or corrective actions have been identified and assigned for resolution.

An emergency change performed in accordance with the approved process is not itself an exception. Retrospective approval does not automatically resolve an unauthorized or improperly handled change. Investigate and address such activity through established firmwide processes.

Management may leverage a common review covering both emergency access and emergency changes where the reviewer is appropriately independent and the review addresses the applicable requirements of AM-04 and CM-04. Separate reviews are not necessary solely because both controls apply.

### Complete the independent review

The reviewer reconstructs the timeline from the incident, authorization, deployment and validation records. Check what changed against what the emergency required. Confirm that any permitted deferred testing or approvals occurred within the firmwide timeframe. Record unresolved items, owners and due dates.

Use AM-04 for emergency access and CM-02 for production reconciliation. An emergency change deployed through the regular pipeline may need no emergency access. A break-glass login used only for diagnosis may involve no production change.

## Evidence Expectations

Retain records demonstrating that emergency changes were appropriately classified, authorized, implemented and independently reviewed, and that management addressed identified issues.

### Design Evidence

Maintain current documentation describing:

- Applicable firmwide emergency change criteria, procedures, authorization responsibilities and timeframes.
- Approved emergency deployment mechanisms and applicable testing, implementation validation and recovery arrangements.
- Retrospective review responsibilities, criteria and timing.
- How emergency changes are identified in actual production change records and included in CM-02.

### Execution Evidence

Management should be able to produce the population of emergency production changes for a specified assessment period, with evidence that it is complete and accurate. Leverage the actual production change records and reconciliation performed under CM-02 to substantiate coverage; do not establish a duplicate recurring reconciliation under CM-04.

For each emergency change, retain records identifying:

- The circumstances, justification for emergency classification, proposed change scope and affected production resources.
- Applicable authorization, including the approver's identity and approval date and time.
- The impact assessment, testing performed and results, including any permitted deviations or testing limitations and outstanding testing requirements.
- The actual change, affected resources, implementation identity or automated process, implementation date and time, and version or configuration where applicable.
- The outcome of implementation validation, unintended effects and applicable recovery actions.
- The independent retrospective reviewer's assessment, conclusion, identity and completion date.
- Required corrective actions, outstanding testing or documentation, and evidence of resolution or approved disposition.
- Related incident and emergency access records where applicable.

Management may leverage existing change management tickets, incident records, source control and deployment records, emergency access reviews and system-generated evidence where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## Common Implementation Gaps

- Routine changes are classified as emergency changes to bypass the normal process.
- Emergency classification is not supported by documented justification.
- Applicable authorization or approval timing requirements are not followed.
- Testing limitations are not documented or outstanding testing is not completed.
- The actual implementation cannot be linked to the authorized emergency change.
- Implementation results or unintended impacts are not validated.
- Retrospective approval is recorded without assessing the circumstances, authorization or actual activity.
- The retrospective review is not independent or is completed outside the applicable timeframe.
- Emergency changes are omitted from the actual production change population.
- Outstanding corrective actions are not tracked to resolution.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [AM-04 — Emergency and Break-Glass Access](../access/Alternative_and_Break_Glass_Access.md)
- [CM-01 — Production Change Management](Production_Change_Management.md)
- [CM-02 — Production Change Monitoring](Unauthorized_Change_Detection.md)
- [OP-06 — Incident Management](../operations-and-resilience/Incident_Management.md)
