# Configuration Compliance

**Control ID:** CM-06  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management compares actual technology configurations with approved baselines to identify deviations that could affect operational reliability, data integrity or control performance. Management investigates deviations, corrects them or obtains approved exceptions under firmwide requirements.

This control applies to platform, compute and infrastructure resources subject to approved configuration requirements. Use existing enterprise assessments where they cover the relevant resources and settings. Assess any remaining gaps separately. Cybersecurity retains responsibility for security-specific configuration standards and assessments.

## Control Design

| Design Consideration | Practice |
|---|---|
| Approved Baselines | Identify applicable firmwide standards and approved templates. Document the baseline version, approval and effective date. Use approved technology-specific requirements where additional coverage is necessary. |
| Resource Coverage | Identify the authoritative inventory and map each applicable resource to its baseline and version. Include resources provisioned outside standard workflows. |
| Setting Coverage | Map each applicable baseline requirement to the setting or check that evaluates it. Identify requirements the assessment tool cannot evaluate and establish how to assess them. |
| Frequency and Ownership | Document the responsible team, assessment triggers and applicable periodic review intervals in the technology-specific RCM. Assess configurations at implementation, following material changes to configurations or baselines, and at intervals determined by risk and firmwide requirements. For continuous monitoring, specify how often the team reviews failures and unresolved deviations. |
| Automated Assessments | Define how the team confirms successful execution and identifies failed checks, unreachable resources, stale results and gaps in monitoring coverage. |
| Baseline Changes | Apply established change procedures to baseline and assessment rule changes where applicable. Confirm that the checks reflect the approved version in effect. |

### Illustrative Application — Kubernetes

Compare the cluster inventory with the clusters included in the compliance report. For each cluster, identify the approved template version and compare the deployed settings with its requirements. Include clusters created outside the standard provisioning process. An approved template documents the intended starting configuration. A comparison with current settings reveals subsequent drift.

## Control Execution

### Determine when to assess

The platform owner identifies the applicable approved baseline and initiates an assessment at implementation, after material changes and at intervals established by risk and firmwide requirements.

| Trigger | Coverage decision |
|---|---|
| New resource | Compare the deployed resource with the current baseline, including settings inherited from shared templates. |
| Material configuration change | Identify the affected resources and dependencies. Verify the changed settings and related controls. |
| Revised baseline | Identify the population subject to the revision and its effective date. Confirm that the assessment rules reflect the new requirements. |
| Scheduled assessment | Reconcile current resources to the assessment results. Include newly created resources and investigate missing or stale results. |

### Compare actual settings

1. Obtain the current resource inventory and applicable baseline versions. Reconcile the inventory to the resources assessed and investigate missing or unexpected resources.
2. Confirm that the assessment covers the applicable settings for each baseline. Document why any setting does not apply. Obtain supplemental evidence for checks outside the tool's coverage.
3. Compare actual settings with approved values. Record deviations and identify resources or settings that could not be assessed. Investigate failed or incomplete assessments and repeat them or use another reliable source.
4. Evaluate the impact of deviations. Check whether an existing exception covers the resource, setting and assessment period. An approved change may still introduce a baseline deviation. Refer unexplained production changes for investigation under CM-02.
5. Correct deviations through applicable change procedures and verify the resulting settings. Where correction requires an exception, follow GOV-06 and track the approval, conditions and expiration date.
6. Record the review date, reviewer, conclusion and outstanding actions. Distinguish compliant results, deviations, approved exceptions and unassessed items. Report coverage limitations alongside any compliance rate.

A missing or failed check leaves the affected item unassessed. Keep it out of the compliant count until reliable evidence supports a conclusion. An approved exception permits a specified deviation while its conditions remain valid.

### Interpret the result

The reviewer distinguishes a verified match, a deviation, an approved exception and an unassessed setting. A missing scan, unsupported setting or failed collection provides no basis for a compliant result. Obtain alternate evidence or document and escalate the gap.

For an exception, verify the exact resource, setting, approved value and validity period. After correction, compare the live setting with the baseline again. An approved template update alone cannot establish that the deployed resource changed.

## Evidence Expectations

### Design Evidence

Maintain the approved baselines and version history, the mapping of resources and required settings to assessment checks, and the documented schedule and responsibilities. Where an enterprise service performs the assessment, identify the coverage it provides and how the team addresses gaps.

### Execution Evidence

Retain or reference the following records for each assessment period.

- **Resources covered.** Keep the source inventory, assessment population, extraction dates and filters, and the reconciliation explaining any differences.
- **Settings evaluated.** Keep the applicable baseline version, expected values and actual settings or reliable comparison results. Include evidence for any supplemental checks.
- **Assessment results.** Keep dated reports or automated execution records showing successful and failed checks, unreachable resources, omitted settings and the outcome of follow-up assessments.
- **Review conclusion.** Record who reviewed the results, when the review occurred, what remained unassessed and how those limitations affected the conclusion.
- **Corrective actions.** Keep the deviation assessment, assigned actions and subsequent results confirming correction. For approved exceptions, retain the approval, scope, conditions and expiration date.

Use existing enterprise records wherever they demonstrate these requirements. Retain evidence in accordance with firmwide retention requirements.

## Common Implementation Gaps

- The assessment omits resources created outside the standard provisioning process.
- The team applies an outdated baseline or omits required settings from automated checks.
- The reviewer relies on the provisioning template without checking current configurations.
- Failed checks and unreachable resources disappear from the compliance report.
- The team closes a deviation when a ticket closes without verifying the corrected setting.
- Expired exceptions continue to suppress findings.

## Related Controls

- [CM-01 — Production Change Management](Production_Change_Management.md)
- [CM-02 — Production Change Monitoring](Unauthorized_Change_Detection.md)
- [GOV-06 — Technology Risk Exception Management](../governance/Exception_Management.md)
- [OP-08 — Technology Version and Support Management](Technology_Lifecycle_Management.md)
- [GOV-02 — Technology Asset Inventory Management](../governance/Resource_Inventory_Completeness_and_Ownership.md)
