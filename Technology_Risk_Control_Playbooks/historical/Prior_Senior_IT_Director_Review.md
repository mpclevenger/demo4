# Senior IT Director review — Technology Risk Control Playbooks

**Review date:** December 19, 2026  
**Disposition:** Recommended for functional-owner validation and controlled adoption as generic implementation guidance.  
**Review basis:** Design and documentation review, not an assessment of actual controls in operation.

## 1. Executive assessment

The playbook library is materially more useful than a single long implementation guide. It explains what needs to be established, how an operator can perform the control, what credible evidence looks like, and how to deal with deviations. It is sufficiently detailed for technical teams to use without prescribing a particular product or replacing established firm procedures.

I reviewed all 44 individual playbooks and their traceability to the 28 Kubernetes and 36 Databricks source controls. The previously approved Access Provisioning and Authorization playbook was retained as the baseline; the other 43 are new drafts. Several source rows map to complementary playbooks. Consolidating common objectives across the two platforms does not eliminate or renumber any source controls.

**Review results:** No high-priority documentation/design findings identified. Three medium-priority findings were identified and resolved through wording or traceability safeguards; two low-priority adoption recommendations remain. These are observations on the playbook design, not findings about the operation or maturity of the underlying environments.

I recommend retaining the current granularity and five-section format. In particular, keep the separation between human access, non-human identities, access removal, assignment reconciliation, user access reviews and roles-to-permissions reviews. These address different risks and have different evidence populations. Likewise, retain separate change authorization, emergency changes, change segregation and unauthorized change detection, and the distinct recovery, backup and exercise objectives.

Do not present the library as a new enterprise control standard or as evidence that existing requirements are satisfied. The applicable source RCM and approved firm processes govern each implementation. Where Cybersecurity controls are relevant, preserve the **CS** designation and work directly with that team to assess coverage and whether requirements are appropriate or need amendment. Do not interpret inclusion of these playbooks as an identified cybersecurity deficiency.

## 2. Scope and approach

The review considered:

- **Source fidelity:** whether every source control has a corresponding playbook, and whether material source-specific requirements survive the generic language.
- **Control boundaries:** whether the control outcome, applicable population and roles are clear, and adjacent controls are complementary rather than redundant.
- **Execution practicality:** whether the steps are actionable, compatible with existing firm processes, and usable for manual, automated or shared-responsibility arrangements where appropriate.
- **Evidence reliability:** whether evidence shows actual execution and outcomes rather than approvals, tickets or current-state screenshots alone; whether completeness and accuracy, period and limitations are addressed.
- **Exception handling:** whether failures, unauthorized activity, approved exceptions and unresolved limitations can be distinguished and tracked to closure.
- **Policy neutrality:** whether implementation choices, examples and frequencies are framed as applicable guidance rather than invented firm mandates, mandatory tools, universal thresholds or unapproved procedures.
- **CS interface:** whether the security-related pages retain consultation with Cybersecurity rather than implying a Technology Risk conclusion about existing cybersecurity control effectiveness.

The inputs were the two saved management RCM baselines, the approved provisioning playbook and the crosswalk, plus all individual playbooks. No system configuration, authoritative reports, control owner interviews, current architecture, operational evidence, applicable enterprise standards or test results were available for verification. I did not test or attest to control design as implemented or operating effectiveness. Generic guidance was reviewed on its own terms; product-specific technical behavior and actual enforcement remain to be validated during implementation.

## 3. Prioritized review findings

Severity reflects the risk of misapplying the **documentation** in an implementation, not an assessed RCM risk rating.

| Priority | Interpretation |
|---|---|
| High | Material omission or misleading requirement that should prevent publication as guidance until resolved. |
| Medium | Meaningful ambiguity or source-specific requirement that needs explicit guardrails to avoid inappropriate implementation or testing. |
| Low | Adoption, clarity or maintainability improvement that need not block initial guidance release. |

### M-01 — Explicit source approval requirements versus automated provisioning

**Priority:** Medium  
**Location:** Approved Access Provisioning and Authorization, §§2.2, 3.2, 4.1; Access Assignment Reconciliation; RCM crosswalk (PG-02).  
**Observation:** The approved generic baseline permits an approved eligibility rule to provide equivalent authorization for automatic grants without an individual request. This is an appropriate implementation pattern in general, but Databricks PG-02 explicitly calls for a complete and appropriately approved onboarding request for user/group access. The generic alternative could otherwise be read as a blanket waiver.
  
**Risk:** A deployment may satisfy the generic evidence description yet fail to demonstrate the applicable RCM requirement.

**Recommendation:** Preserve the approved baseline unchanged and make the source-specific requirement explicit in its implementation mapping. Use the approved request mechanism unless the accountable control owner confirms that an authorized equivalent fulfills the RCM. Automated delivery of an approved request is not the same as waiving the request. Annual direct user/group assignment reconciliation remains distinct from both onboarding authorization and periodic current-access appropriateness review.

**Disposition:** Resolved in the crosswalk, verified. The approved baseline was not edited. Actual equivalency decisions must still be validated during implementation; the crosswalk does not itself authorize a deviation.

### M-02 — Inventory reconciliation and unmanaged-resource exceptions

**Priority:** Medium  
**Location:** Resource Inventory Completeness and Ownership, §§2–4; RCM crosswalk (K8S-03, PG-01).  
**Observation:** The generic page advocates independent corroboration of the managed inventory. Kubernetes K8S-03 explicitly requires independent reconciliation and tracking and formal approval of clusters outside the designated management platform. Databricks PG-01 specifies reconciliation against available platform records. The stronger generic approach is useful guidance but should not unilaterally expand the latter source requirement; conversely, it must not obscure the explicit Kubernetes exception requirement.

**Risk:** The wrong reconciliation population or exception standard could either omit unmanaged resources or introduce an unsupported assessment requirement.

**Recommendation:** Keep the generic two-sided inventory approach and explicitly distinguish both source requirements. In Kubernetes, establish the full population independently of the designated management platform, compare both populations, and track and obtain formal exception approval for uncovered clusters. In Databricks, reconcile against the available platform records as specified; use independent corroboration where practical without treating it as a newly mandated control.

**Disposition:** Resolved in the crosswalk, verified. Owners must identify and validate actual authoritative inventory sources, coverage and exception records.

### M-03 — Preauthorized production changes must not bypass required review

**Priority:** Medium  
**Location:** Production Change Management, §§2, 3.1, 4; RCM crosswalk (K8S-13/14).

**Observation:** The initial standard-change option could be read as permitting preauthorization in place of explicit testing, independent review or authorization. Repeatable, approved delivery workflows can be efficient, but the category alone does not establish that the applicable source control has been satisfied.

**Risk:** An inappropriate standard-change classification could allow production modifications without required independent review or adequate testing.

**Recommendation:** Restrict streamlined paths to cases permitted by firm requirements and the RCM. Require establishment of eligibility, approved scope, appropriate testing, independent review and authorization equivalent to applicable requirements, and evidence that actual implementation follows the approved conditions. A change outside those conditions must follow the ordinary or emergency process, as applicable. A test rationale cannot waive testing requirements that remain applicable.

**Disposition:** Resolved in the revised playbook and crosswalk, verified. Sections 2, 3.1 and 4 now expressly preserve these conditions; the authorization completion criterion requires demonstrable equivalence rather than merely a standard-change label.

### L-01 — Operationalize the mapping without creating parallel procedures

**Priority:** Low  
**Location:** Library-wide, particularly the design and execution sections.

**Observation:** Generic guidance intentionally does not specify the firm's actual roles, tools, authoritative data sources, thresholds, policies or exact implementation routes. That information must still be known by operators and reviewers before the guidance becomes executable for a particular service.

**Recommendation:** For each applicable source control, maintain a concise implementation mapping or reference the existing authoritative runbook. Record:

- In-scope systems, resources and implementation layers; explicit exclusions and their basis.
- Accountable owner, operating team, approver/reviewer and enterprise process owner as applicable.
- Existing workflow or technical enforcement path and applicable approved policy/standard.
- Source RCM frequency or trigger, required approval criteria, thresholds and timing where applicable.
- Authoritative evidence source(s), population extraction or monitoring coverage and reproducible validation method.
- Approved exception path, remediation ownership and escalation mechanism.

Use existing approved procedures where they provide coverage. Do not create a new procedure, review campaign, ticket or screenshot requirement solely because the generic page includes a corresponding example. A single reliable automated record may meet several evidence criteria.

**Disposition:** Open — adoption recommendation for management and control owners. Not a deficiency in the generic guidance.

### L-02 — Develop worked evidence examples after owner validation

**Priority:** Low  
**Location:** Library-wide, evidence and completion criteria.

**Observation:** The pages provide strong evidence principles and realistic examples. Operators may nevertheless need an illustration of a complete evidence chain, especially where enterprise and local administrative paths interact.

**Recommendation:** After confirming approved processes, create a small number of sanitized worked examples (not additional controls or mandatory checklists). Prioritize: automated human access with approved scope and actual grant, production release with approval/test/deployment correlation plus direct-path coverage, and recurring monitoring or inventory with scope and completeness validation. Show how to retain reliable existing records and how missing coverage is escalated. Do not use synthetic evidence as proof of actual performance or expose credentials, secrets or sensitive personal data.

**Disposition:** Open — optional adoption enhancement.

## 4. Individual playbook review

**Satisfactory** means the draft is suitable for use as generic control guidance, subject to functional-owner validation. It does not conclude the control is implemented, appropriately designed for every environment or operating effectively. Source references are from the saved RCMs; multiple references may identify different parts of a broader source control.

### Access and identity (8)

| Playbook | Source controls | Disposition | Review comment |
|---|---|---|---|
| Access Assignment Reconciliation | PG-02 (annual reconciliation) | Satisfactory; M-01 resolved in crosswalk | Good separation of original authorization vs current appropriateness; point-in-time population and unchanged baseline guardrails preserve the approved scope. |
| Access Provisioning and Authorization | K8S-07; IAM-01; PG-02 (onboarding authorization only) | Approved baseline retained; M-01 resolved in crosswalk. | Distinguishes approval from the effective assignment, provides automated eligibility criteria and tests actual grant population rather than tickets alone. |
| Access Removal | K8S-08; IAM-02 | Satisfactory | Clear distinction between termination and transfer; authoritative lifecycle events and effective revoke time avoid reliance on completed ticket lists alone; no new timing standard. |
| Alternative and Break-Glass Access | K8S-10 | Satisfactory | Differentiates ongoing approved alternate routes from emergencies; secure custody, attributable activity, independent post-use review and return to restricted state. |
| Non-Human Identity Management | K8S-11; IAM-05 | Satisfactory | Six practical purpose classifications, accountable ownership and effective privileges, credential lifecycle and system-generated identities; no secret material or duplicate human review. |
| Platform Administrative Access | K8S-04 | Satisfactory | Explicit approved identity provider and MFA for interactive administration; validates all interfaces, effective permissions and alternate paths; non-human flows not subject to interactive MFA. |
| Roles-to-Permissions Review | K8S-12; IAM-04 | Satisfactory | Reviews role design, inherited and predefined permissions distinct from membership; assesses intended function and material-change authorization; verifies actual revised privileges. |
| User Access Review | K8S-09; IAM-03 | Satisfactory | Reconciles source population to central campaign, evaluates who retains which permission, addresses inherited pathways and verifies completed revocation rather than closed campaign items. |

### Governance and lifecycle (7)

| Playbook | Source controls | Disposition | Review comment |
|---|---|---|---|
| Exception Management | PG-05 | Satisfactory | Appropriate approval authority, scope, expiry and conditions; quarterly review where specified; no implicit renewal or retrospective cure of unauthorized deviation. |
| Platform Ownership and Shared Responsibility | K8S-01 | Satisfactory | Assigns accountability separately from performance; validates actual shared/provider arrangements without duplicate vendor assurance. |
| Platform Standards | PG-04 | Satisfactory | Enterprise standards inherited by reference; local supplement aligned, reviewed and communicated; distinguishes defining requirements from testing compliance. |
| Resource Inventory Completeness and Ownership | K8S-03; PG-01 | Satisfactory; M-02 resolved in crosswalk | Strong two-sided reconciliation, independent sources, owner validation and formal unmanaged-resource exception coverage. Preserve the source-specific independent vs available-platform-record requirement in the crosswalk. |
| Resource Retirement and Decommissioning | K8S-02; PG-06 | Satisfactory | Distinguishes actual retirement from inventory removal; pre-retirement impact, data retention, credential/integration disposal or reassignment, and actual historical retirement population. |
| Resource and Workload Onboarding | K8S-02; PG-03 | Satisfactory | Requires authorization and readiness before applicable implementation; material-change reassessment vs ordinary change management, actual governance enrollment and operational handoff. |
| Third-Party Assurance | K8S-28; TPD-01 | Satisfactory | Evaluates actual service, coverage and period; provider findings, subservice limitations and retained customer obligations; leverages existing enterprise assessment without duplicate review. |

### Change and configuration (9)

| Playbook | Source controls | Disposition | Review comment |
|---|---|---|---|
| Change Segregation of Duties | C-02 | Satisfactory | Assesses effective combined capabilities including workflow administration and impersonation; preserves continuous restrictions and quarterly assessment; requires appropriate compensating controls and validation. |
| Compute Configuration Management | CFG-03 | Satisfactory | Preventive policy behavior, actual enforcement and delegated/dynamic creation coverage; separates configuration restrictions from resource demand or consumption. |
| Configuration Baselines and Compliance | K8S-05; CFG-01 | Satisfactory | Applicable baseline versions, imports and overrides; compare actual state, record unassessed separately, preserve quarterly verification where required. |
| Emergency Change Management | K8S-15 | Satisfactory | Follows established emergency classification, authorized timing, testing and retrospective review; retains actual production changes and temporary configuration disposition; distinguishes emergency access. |
| Environment and Resource Segregation | K8S-17; CFG-02 | Satisfactory | Defers dedicated versus logical isolation decision to approved architecture standards; validates effective access and shared paths, preserves quarterly verification where specified. |
| Production Change Management | K8S-13; K8S-14; C-01 | Satisfactory after M-03 revision | Separates workload release chain and platform configuration changes with actual implementation and post-validation; revised preauthorized path now preserves applicable testing, independent review and authorization. |
| Technology Lifecycle Management | K8S-06; LC-01 | Satisfactory | Actual deployed version and support status; edition/maintenance arrangements, component dependencies, approaching deadlines and verified remediation. |
| Unauthorized Change Detection | K8S-16; C-03 | Satisfactory | Reconciles actual events to valid authorization, includes alternate and transient paths, validates detection coverage independently of alert population, retains monthly cadence where specified. |
| Vendor Release and Change Assessment | LC-02 | Satisfactory | Actual service/dependency impact, relevant announcement triage and downstream communication; differentiates vendor-controlled release from firm change authorization. |

### Operations and resilience (10)

| Playbook | Source controls | Disposition | Review comment |
|---|---|---|---|
| Audit Logging and Reliability | K8S-22; O-05 | Satisfactory | Required events mapped to each dependent control with central collection where required, end-to-end source tests, collection health, impact of missing history, annual configuration and coverage assessment when applicable. |
| Automated Job and Workload Monitoring | K8S-23; O-02 | Satisfactory | Detects never-started and partially successful workloads, reconciles expected executions, assesses downstream impact and controls reruns and retries. Separates operational success from data quality. |
| Backup and Data Recoverability | K8S-26; R-02 | Satisfactory | Appropriate backup/restore vs replication vs reconstruction, persistent-state and external dependency scope, absent and partial backups and restoration of coverage without overstating historical gaps. |
| Capacity and Performance Management | K8S-25; CAP-01 | Satisfactory | Current and anticipated demand, headroom, burst constraints, shared dependencies and scaling limits; confirms outcome of remediation without duplicating approval. |
| Incident Management | K8S-24; O-03 | Satisfactory | Qualification, severity, escalation, restoration, residual impact and closure; population tested against relevant monitoring and provider sources. |
| Platform Health and Availability Monitoring | K8S-24; O-01 | Satisfactory | Critical dependency and service-level coverage; monitoring failure and alert suppression distinguished from uptime; operational issue vs incident boundary explained. |
| Problem Management | O-04 | Satisfactory | Distinguishes symptoms, causes and actions; qualifying incident population, supported RCA and effective corrective action with uncertainty and residual risks. |
| Recovery and Continuity Planning | K8S-27; R-01 | Satisfactory | Service-criticality objectives, dependencies, resilience design and realistic management/access service disruption; approved recovery strategy and executable plans separate from testing. |
| Recovery and Resilience Testing | K8S-26; K8S-27; R-03 | Satisfactory | Actual elapsed recovery, data loss, functional outcome and failure scenarios; distinguishes technical validation from tabletop discussion and nonproduction limitations. |
| Resource Consumption Management | CAP-02 | Satisfactory | Approved usage/budget expectations, attribution and variance drivers; validates units and rates, no arbitrary budget threshold; avoids confusing authorized growth with exceptions. |

### Data and security (10)

| Playbook | Source controls | Disposition | Review comment |
|---|---|---|---|
| Artifact and Image Security | K8S-20 (CS) | Satisfactory | Pre-production source and vulnerability assessment, immutable traceability to actual released artifact, approved thresholds and exceptions; no invented scanning gaps. |
| Data Governance Coverage | DG-01 | Satisfactory | Actual asset-to-governance mechanism matches, independently corroborated discovery, accountable business ownership, lineage maintenance only where applicable; annual verification preserved. |
| Data Quality Management | DP-02 | Satisfactory | Business-defined fitness criteria, rule mapping and independent accuracy comparator; monitors missing checks, assesses downstream impact and avoids universal tolerances. |
| Data Retention and Disposal | DG-03 | Satisfactory | Requirement-to-asset mapping, authorized preservation, disposal actual evidence and owner verification; distinguishes active data, archival and backup expiry without inventing retention periods. |
| Network Segmentation and Restrictions | K8S-18 (CS) | Satisfactory | Designated CS consultation; architecture, allowed flows and effective enforcement, avoids universal network rule and unapproved production testing. |
| Published Output Validation | VC-01 | Satisfactory | Distinguishes business validation from technical execution; pre-publication approval of materially changed version with expected/actual results, publication traceability, and ordinary refresh exclusion. |
| Secrets and Credential Protection | K8S-19 (CS) | Satisfactory | CS-led assessment of existing credential arrangements by class; no arbitrary rotation or central store mandate; explicitly prohibits collecting actual secret values. |
| Source-to-Target Reconciliation | DP-01 | Satisfactory | Transfer-boundary, key and control total approaches account for transformations and offsetting differences; controls missing runs, retries and unresolved discrepancies before reliance. |
| Underlying Resource Access | DG-02 | Satisfactory | Explicit bypass and identity delegation assessment, effective restrictions on alternate paths and annual assessment where required; does not prohibit legitimate support or recovery routes. |
| Workload Security Policy Enforcement | K8S-21 (CS) | Satisfactory | Effective scope and enforcement mode; distinguishes audit or warning mode from prevention; existing standards, exemptions, delegated paths and CS-agreed disposition. |

## 5. Final adoption conditions and residual decisions

The remaining decisions are about the actual environments and enterprise requirements, not additional generic playbook drafting:

| Decision | Recommended next step |
|---|---|
| Applicable control scope | Confirm which RCM and playbooks apply to each service or platform and layer; include management, direct and delegated pathways and external dependencies where applicable. |
| Existing enterprise processes | Confirm ownership and coverage of IAM, change, incident, problem, backup, lifecycle, vendor assurance, and risk exception processes. Reference existing documentation and identify material uncovered paths. |
| Architecture and standards | Confirm approved environment isolation and other architectural requirements; validate actual topology and the responsibility boundary for each service. |
| Evidence and frequency | Confirm source populations, available history, extraction reliability and actual required cadence. Resolve source items whose cadence is explicitly to be confirmed; do not substitute a generic example for an approved requirement. |
| Cybersecurity | Ask Cybersecurity to assess the four CS topics against existing requirements and actual coverage, including whether requirements are appropriate or should be changed. Confirm responsibilities, approved exceptions and any necessary follow-up directly with that team. |
| Application and data ownership | Establish the accountable business or resource owner for access, data quality, reconciliations, published outputs, records retention and downstream impact as applicable. |
| Governance of implementation guidance | Identify the function responsible for maintaining this generic library, version control it, and update source mappings when approved control requirements change. |

**Release opinion:** Ready for functional-owner review and use as proposed implementation guidance. All 44 pages were reviewed; the three medium documentation findings are resolved. The two low-priority enhancements support rollout but are not obstacles to use. Acceptance of actual service-specific control implementation, responsibility assignments, deviations and control effectiveness remains with the applicable owners and established governance processes. 
