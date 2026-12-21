# Direct Data Modifications

**Control ID:** DM-06  
**Domain:** Data Management and Integrity  
**Recommended Frequency:** Ongoing restrictions; risk-based periodic review  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Direct modifications to production data are appropriately restricted, authorized and monitored.

Management identifies all direct modification paths, including databases, SQL interfaces, administrative tools, scripts, notebooks, service accounts and underlying storage. Management validates population completeness and accuracy. Routine automated exclusions require documented justification, supporting evidence and detection of deviations.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Technology reviews direct write activity. Business owners validate business outcomes where required.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Scope | Identify all paths for direct production data modifications outside approved application and processing workflows, including databases, SQL interfaces, tools, scripts, notebooks, service accounts and underlying storage. |
| Restriction | Define authorized identities, approved use cases, approval authority and validation requirements; coordinate business ownership of data and results. |
| Actual activity | Establish reliable records of direct writes and modification scope across all paths, including human and non-human activity. |
| Exclusions | Document evidence-supported routine automated activity profiles and detect deviations from those profiles. |

### Review of Automated Activity

Limit exclusions to approved routine activities supported by observed history, permitted resources, expected write patterns and restrictions on interactive use. Retain the raw population. Reconcile excluded and reviewed activity to the source totals. Return deviations and unsupported exclusions to the review. Account identity alone cannot justify an exclusion.

## 3. Control Execution

1. Restrict direct data modification privileges to approved identities and use cases.
2. Obtain authorization for direct modifications and validate results in accordance with applicable requirements.
3. Extract actual modifications for the review period, validate population completeness and accuracy and reconcile to approved requests.
4. Investigate unauthorized, unexplained or inaccurate modifications, validate remediation and retain review evidence.

Include database, storage, administrative, script, notebook and service account paths. Match actual writes to authorized scope and compare affected records with intended results. Investigate unexpected writes.

## 4. Evidence Expectations

### Control Design

- Direct modification paths and privilege inventory, authorization and validation procedures.
- Log coverage, reconciliation methodology and exclusion criteria.

### Control Execution

Retain access listings, source extracts, parameters and counts, approval matches, result checks, reviewer conclusions and corrective actions. Preserve exclusion support and deviation results.

- Approved requests and actual modification population, parameters, counts and completeness/accuracy support.
- Reconciliation, post-modification validation, reviewer sign-off and exception resolution.
- Approved routine exclusions and deviation monitoring where applicable.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Reviewing only approved requests.
- Omitting notebooks, service identities or underlying storage.
- Broad write privileges without approval.
- No validation of modified data or unsupported automated exclusions.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [CM-02 — Production Change Monitoring](../change-and-configuration/Unauthorized_Change_Detection.md)
- [AM-03 — User Access Review](../access/User_Access_Review.md)
- [AM-09 — Roles-to-Permissions Review](../access/Roles_to_Permissions_Review.md)
- [OP-01 — System Logging and Reliability](../operations-and-resilience/Audit_Logging_and_Reliability.md)
- [DM-03 — Business Output Validation](Published_Output_Validation.md)
