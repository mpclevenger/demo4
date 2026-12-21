# Production Change Monitoring

**Control ID:** CM-02  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** Quarterly  
**Oversight:** Technology Risk

## Purpose and Applicability

Designated reviewers periodically reconcile actual production changes to approved change records to identify unauthorized or unexplained activity. Management investigates identified discrepancies, assesses their impact and remediates exceptions.

This control applies to production changes across all applicable technology layers and change paths, including changes performed by human and non-human identities through standard, direct, automated and emergency mechanisms. Coverage includes application code, database objects, infrastructure, configurations, processing logic and deployment pipelines.

Management may leverage existing firmwide or automated reconciliation processes where they address the applicable control requirements. Management completes the reconciliation quarterly or more frequently; continuous automated reconciliation may satisfy this requirement where coverage, execution and exception review are demonstrable.

[CM-01](Production_Change_Management.md) and [CM-04](Emergency_Change_Management.md) address the authorization and implementation of normal and emergency changes. This control assesses whether actual changes correspond to authorized activity; it does not repeat every change management testing requirement. Direct modifications to production data are addressed under [DM-06](../data-and-security/Direct_Data_Modifications.md).

## Control Design

Management should address the following when establishing or evaluating production change monitoring.

| Design Consideration | Practice |
|---|---|
| Change Scope | Identify applicable production technology layers, change types and all paths through which changes can occur, including direct access, native administration interfaces, deployment pipelines and emergency mechanisms. Distinguish changes to production technology from routine operational activity and direct modifications to business data. |
| Source Records | Establish the system-generated records that capture actual production changes on each path. Use actual change records, rather than approved tickets, as the starting population. |
| Source Coverage and Reliability | Confirm that the sources capture applicable change types, identities and affected resources throughout the review period. Leverage OP-01 to validate logging coverage and reliability, including collection failures, missing periods and material configuration changes. |
| Population Validation | Define how management validates the completeness and accuracy of source extracts, including covered resources, time boundaries, filters, counts and relevant fields. Establish how redundant events are identified without losing the ability to trace each underlying event. |
| Reconciliation Method | Define how the actual change, affected resource, scope, timing and version or artifact where applicable are matched to corresponding approved change records. Include applicable normal, standard and emergency authorization arrangements. |
| Automated Activity | Include changes performed by non-human identities, including deployment identities. Apply the routine automated activity exclusion guidance below only where the applicable risk is addressed and the exclusion is supported by evidence. |
| Reviewer and Frequency | Assign knowledgeable reviewers with appropriate independence from the activity being assessed. Establish the quarterly review schedule or more frequent cadence. Provide reviewers with the applicable change criteria and access to supporting source and authorization records. |
| Exception Management | Define how unmatched, unauthorized, unexplained or inconsistent changes, incomplete populations and overdue corrective actions are investigated, escalated and resolved in accordance with firmwide requirements. |

### Illustrative Change Sources

Management selects the sources applicable to its technology and validates their coverage. These examples are not mandatory for every implementation.

| Technology Layer | Illustrative Source Records |
|---|---|
| Application | Deployment history, release records and production file modifications. |
| Database | Schema, stored procedure and other database object modification records. |
| Infrastructure | Infrastructure provisioning and configuration change records. |
| Platform | Management activity records and platform configuration changes. |
| Deployment Pipelines | Pipeline execution history, production deployment records and deployed versions or artifacts. |
| Alternate Change Paths | Direct administrative modifications, native management interfaces and emergency access activity. |

Pipeline execution records alone do not establish a complete production change population where changes can occur through other paths. Identify how changes outside the deployment workflow are captured and included.

### Routine Automated Activity and Exclusions

Distinguish the following activities when establishing population filters:

- **Routine operational activity that is not a production change:** Exclude using documented, applicable filtering criteria. Preserve the raw source records and the basis for classification.
- **Automated production deployments:** Include in the reconciliation, even where a service account, pipeline or other non-human identity performs the change. Management may use automated matching or an authorized predefined change process to demonstrate authorization.
- **Routine automated activity that constitutes a production change:** Exclude from individual reconciliation only where the specific activity is supported by a documented, approved and evidence-based assessment and a mechanism identifies activity outside its expected profile.

Follow **Population Filtering and Exclusion Rationale** (`population-filtering-exclusion-rationale.md`) to document, support and obtain approval for filters and exclusions. Retain the approved rationale with the reconciliation. Include production changes in individual reconciliation until the exclusion is approved and monitoring can detect deviations.

Periodically reassess the exclusion and reassess it following relevant material changes. Where the basis for an exclusion is no longer supported, include the affected activity in the reconciliation and assess the preceding period for potentially unreviewed activity. Automated deployment identities are not exempt merely because they are non-human.

## Control Execution

### Prepare the quarterly reconciliation

The control owner assigns each production change path to a source owner. The source owner provides the unfiltered activity or a reproducible extract, including the time zone, period boundaries and filters. The reviewer confirms that logging covered the full quarter, including newly onboarded resources and periods when collection failed.

Start with what changed in production. Starting with tickets alone misses activity outside the approved process.

### Reconcile the population

1. Obtain unmodified system-generated records of actual production changes for the full review period across every identified source and change path. Retain the extracts and their extraction parameters.
2. Validate completeness and accuracy. Confirm applicable resources, coverage of direct and automated change paths, period boundaries, filters, record counts and relevant fields. Account for source time differences where relevant. Investigate missing records, logging interruptions and gaps in coverage before drawing conclusions.
3. Classify the source events using documented criteria. Identify routine non-change activity, redundant or related events, and approved routine automated exclusions where applicable. Retain the criteria, traceability to the underlying records and evidence that applicable deviations were detected and included.
4. Reconcile the resulting population of actual changes to their corresponding authorized change records. Assess whether the actual change, resource, scope, timing and version or artifact where applicable correspond to the authorization. Where multiple events relate to one authorized change, document the relationship and retain traceability to the individual events. An associated ticket number alone does not demonstrate authorization.
5. Investigate unmatched, unapproved, inconsistent or unexplained activity. Assess whether the change was authorized under the applicable normal, standard or emergency change process, evaluate operational and control impact, and remediate or escalate in accordance with firmwide requirements. Escalate suspected unauthorized activity through established incident procedures.
6. Account for the entire source population, including in-scope changes, out-of-scope events, supported exclusions and consolidated events. Document unresolved population limitations and exceptions, track corrective actions to resolution and retain the reviewer's dated sign-off and conclusion.

A change made through an authorized emergency or standard change process is not an exception solely because it did not follow the normal workflow. Where a reliable population cannot be established, document the limitation, assess the associated exposure and address the coverage gap. Do not report that no unauthorized changes occurred on the basis of incomplete records.

### Automated Reconciliation

Management may leverage automated reconciliation where it applies the approved matching and population treatment criteria to actual change records across the relevant paths. Maintain evidence of the configured criteria, source coverage and successful execution for the review period. Confirm that failed reconciliation runs, unmatched changes, exclusion deviations and other exceptions are identified, reviewed and addressed. Retain the reviewer's conclusion for the applicable period. Changes to reconciliation configurations follow established change management requirements.

### Resolve matching differences

| Result | Reviewer action |
|---|---|
| One ticket covers multiple changes | Trace each affected resource and action to the approved scope. Retain the one-to-many mapping. |
| Several tickets appear plausible | Use the deployment identifier, version, target and time to resolve the match. Keep it open if the evidence remains ambiguous. |
| A service account performed the change | Trace the run to the initiating workflow and authorization. Apply an exclusion only when the documented activity criteria hold. |
| A change was reversed | Retain the original event and reversal. Establish the authority for each action. |
| Source records are incomplete | Seek independent records for the gap, document outstanding limitations and escalate unresolved coverage. Limit the conclusion to supported periods and paths. |

??? example "Account for the full extract"
    A reviewer starts with 120 events. Of these, 15 are non-change activity and five are duplicate events linked to retained records. The remaining 100 distinct changes include 92 matched changes, six supported exclusions and two unmatched changes. The reviewer retains both unmatched items for investigation. The totals balance even though authorization remains unresolved.

## Evidence Expectations

Retain records demonstrating how management established a complete and accurate population, accounted for its treatment, reconciled actual changes to authorization and addressed identified exceptions.

### Design Evidence

Maintain current documentation describing:

- The applicable production change paths, source records and logging coverage relied upon.
- The source extraction, population validation, filtering, consolidation and reconciliation methods.
- The applicable authorization criteria for normal, standard and emergency changes.
- Approved routine automated activity exclusions, supporting assessments and deviation detection arrangements.
- Review responsibilities, frequency and applicable exception handling requirements.
- The configuration and validation of automated reconciliation mechanisms, where applicable.

### Execution Evidence

Retain the unmodified source extracts for the review period, including the source systems, extraction dates, period boundaries, parameters and filters. Retain evidence supporting the completeness and accuracy of the population, including relevant record counts, covered resources, logging continuity and the resolution or documented limitations of any coverage gaps.

Also retain records identifying:

- How the source population was accounted for, including in-scope changes, filtered non-change events, consolidated or duplicate events and activity covered by approved exclusions. Preserve traceability to the underlying source events.
- The approved exclusions applied, evidence supporting their continued applicability and the results of deviation monitoring, including any activity returned to the reconciliation.
- The actual changes reconciled, the corresponding approved change records and the reviewer's assessment of their consistency, including applicable scope, timing and affected resources.
- Changes that could not be matched or were inconsistent with their authorization, the investigation performed, assessed impact and the resolution or outstanding corrective actions.
- The reviewer identity, date of sign-off and conclusion, including any limitations affecting the review's completeness.

For automated reconciliation, retain or reference reliable execution records, results and exceptions for the applicable period, together with evidence that management reviewed and addressed identified issues.

Management may leverage existing logging, change management, automated reconciliation and incident management records where they demonstrate the applicable requirements. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## Common Implementation Gaps

- Approved change tickets are used as the starting population.
- Pipeline records are relied upon without covering changes outside the pipeline.
- Direct database, infrastructure, configuration or emergency changes are omitted.
- Missing logging periods or incomplete source coverage are not identified or investigated.
- Filters or consolidated events cannot be traced to the raw population.
- All service account activity is excluded without evaluating actual activities or effective permissions.
- Automated deployment activity is excluded solely because it uses a non-human identity.
- Approved exclusions lack evidence of continued applicability or detection of deviations.
- Ticket numbers are matched without assessing whether the actual changes correspond to the approval.
- Unmatched changes or reconciliation failures remain unresolved.
- The reviewer concludes that no unauthorized changes occurred despite incomplete source records.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [AM-08 — Non-Human Identity Review](../access/Non_Human_Identity_Management.md)
- [CM-01 — Production Change Management](Production_Change_Management.md)
- [CM-03 — Change Segregation of Duties](Change_Segregation_of_Duties.md)
- [CM-04 — Emergency Change Management](Emergency_Change_Management.md)
- [OP-01 — System Logging and Reliability](../operations-and-resilience/Audit_Logging_and_Reliability.md)
- [OP-06 — Incident Management](../operations-and-resilience/Incident_Management.md)
- [DM-06 — Direct Data Modifications](../data-and-security/Direct_Data_Modifications.md)
