# System Logging and Reliability

**Control ID:** OP-01  
**Domain:** Technology Operations  
**Recommended Frequency:** Continuous  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management configures and maintains system logging and collection mechanisms to support operational and control requirements. Management validates the completeness, accuracy and availability of required records, monitors logging and collection failures, and investigates and corrects identified issues.

This control covers the path from the originating system through collection, storage and reporting. Management may rely on centralized logging services where their coverage and reliability are demonstrated. Cybersecurity retains responsibility for security-specific logging requirements, security monitoring and threat detection.

OP-01 addresses the reliability of the logging process. Each dependent control owner validates the completeness and accuracy of the specific population used for that control. For example, a database may capture all required changes while a reporting filter omits changes made by deployment accounts.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Required Events | Map each dependent control or operational need to the relevant systems, technology layers, activity paths and event types. Identify who maintains the source, collection service and report. |
| Event Details | Capture the identity, action, affected resource, timestamp and outcome needed for the review. Distinguish attempts from successful actions and account for human, non-human, shared and emergency identities. Identify supporting records needed to attribute shared activity to an individual. |
| Time and Collection | Document time synchronization, time zones, collection paths and expected delivery times. Identify filters and transformations that could drop records or change their meaning. |
| Failure Monitoring | Define how teams detect and escalate disabled logging, silent sources, delayed delivery, processing errors and collection failures. Consider expected activity levels so that teams can distinguish a quiet source from a failed one. |
| Retention and Protection | Align retention with firmwide requirements and the periods covered by dependent reviews. Confirm that authorized reviewers can retrieve historical records and restrict unauthorized changes or deletion. Resolve any mismatch between retention and review needs before records expire. |
| Configuration Changes | Apply established change procedures to logging, collection and reporting changes. Identify changes that require renewed end-to-end validation, such as replacing a collector or changing event filters. |

## 3. Control Execution

### End-to-End Validation

At implementation and following material changes, validate each affected logging path.

1. Select known activity that represents the required event types and access paths. Use existing records or controlled testing where appropriate.
2. Confirm that the source generated the expected records. Compare the recorded identity, action, resource, time and outcome with the known activity.
3. Trace the events through collection and storage to the destination. Use source and destination counts or other reliable comparisons to check for lost or duplicate records. Explain differences caused by aggregation, filtering or time conversion.
4. Confirm that the report or search used for the control returns the expected events and preserves the fields needed to interpret them. Investigate discrepancies and repeat affected checks after correction.
5. Record the scope, results and remaining limitations. Confirm that historical records needed for the review period can be retrieved.

### Continuous Monitoring

Monitor logging and collection health throughout operation. Review alerts and investigate unexpected gaps or delays under established procedures. Use existing enterprise monitoring where it covers the required sources and failures. Reliable automated monitoring and end-to-end validation can support this control without a recurring manual comparison of every record.

### Logging Interruptions and Missing Records

1. Identify the affected sources, event types and time period. Document any uncertainty about when the gap began or ended.
2. Investigate the cause, restore collection and confirm that new events reach the destination correctly.
3. Determine whether missing records can be recovered. Validate recovered records against the affected period and identify any remaining gaps.
4. Notify affected control owners. Assess which reviews or conclusions may be affected and whether reliable alternative records cover the gap.
5. Document the impact, alternative evidence, unresolved limitations and corrective actions. Track outstanding actions and escalate through established incident procedures where applicable.

Restoring collection confirms that new events are flowing. Assess historical coverage separately before relying on records for the affected period.

## 4. Evidence Expectations

### Control Design

Maintain the source and event inventory, the controls that rely on each source, and the collection path through to reporting. Retain or reference the applicable configurations, filters, retention settings, access restrictions, monitoring rules and escalation responsibilities.

### Control Execution

| Activity | Records to Retain |
|---|---|
| End-to-End Validation | The implementation or change that triggered validation, date, person performing the check, known events, source and destination results, relevant report parameters, discrepancies and conclusion. |
| Ongoing Monitoring | Collection health history for the period, alerts and investigation records. Where a central team monitors collection, retain or reference records showing which sources it covered. |
| Historical Availability and Protection | Examples of records retrieved for the required period and evidence of the restrictions governing modification and deletion. |
| Failure Resolution | The affected sources and dates, incident or support records, restoration checks, recovery results, affected controls, alternative evidence and any unresolved limitations or follow-up actions. |

Use existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- A source sends records successfully but omits a required event type or access path.
- Monitoring shows that the collector is running while an individual source has stopped reporting.
- Timestamp conversions, filters or field mappings distort results.
- Reports combine attempted and successful changes without distinguishing the outcome.
- Records expire before the dependent review takes place.
- The team closes a collection incident without assessing missing historical records or notifying affected control owners.

## Related Controls

- [AM-04 — Emergency and Break-Glass Access](../access/Alternative_and_Break_Glass_Access.md)
- [CM-02 — Production Change Monitoring](../change-and-configuration/Unauthorized_Change_Detection.md)
- [DM-06 — Direct Data Modifications](../data-and-security/Direct_Data_Modifications.md)
- [OP-02 — Job and Workflow Monitoring](Automated_Job_and_Workload_Monitoring.md)
- [OP-06 — Incident Management](Incident_Management.md)
- [SEC-03 — Secrets and Credential Protection](../data-and-security/Secrets_and_Credential_Protection.md)
