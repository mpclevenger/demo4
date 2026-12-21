# Technology Version and Support Management

**Control ID:** OP-08  
**Domain:** Technology Operations  
**Recommended Frequency:** Quarterly  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management reviews deployed versions quarterly, subject to applicable firmwide requirements. Management plans upgrades, replacements or retirement before support expires. A supported version that meets firmwide requirements may remain in use even when a newer release exists.

Includes platforms, operating systems, runtimes, software, dependencies and managed services. Management leverages existing enterprise lifecycle processes; Cybersecurity retains oversight of security patching and vulnerabilities.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Use enterprise inventories and support agreements. Cybersecurity oversees security patching and vulnerabilities.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Inventory | Identify applicable platforms, operating systems, dependencies, runtimes, software and managed services. |
| Support | Determine approved lifecycle standards, support status and vendor end-of-support information. |
| Planning | Establish ownership and actions for upgrades, replacement or approved exceptions; coordinate security matters with Cybersecurity. |

### Support Arrangements and Dependencies

Confirm that extended support covers the deployed component and version. Check the services provided, limitations, expiration date and alignment with firmwide requirements. Document the basis for the support conclusion.

For Kubernetes, identify who maintains control plane components, worker node operating systems, container runtimes, management services and storage or network integrations. Confirm which dependencies application teams maintain. Include compatibility testing and procurement lead times when estimating completion dates.

## 3. Control Execution

1. Review component versions, support status and upcoming lifecycle milestones.
2. Assess exposure and business impact of unsupported or soon-to-be unsupported components.
3. Assign and track upgrade, replacement or exception actions.
4. Validate completion or maintain approved, time-bound exceptions.

Compare installed versions to applicable support dates. Allow time for dependency testing and migration. Escalate projected gaps before support expires.

## 4. Evidence Expectations

### Control Design

- Component inventory and version sources.
- Lifecycle standards, support criteria and ownership.

### Control Execution

Keep the dated inventory, source coverage checks, vendor terms, support milestones, action owners, target dates and proof of the deployed replacement or approved exception.

- Lifecycle assessments, version and support records.
- Upgrade or replacement action plans.
- Remediation or approved exception records.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Dependencies omitted.
- Support status unknown until expiration.
- No plan before end of support.
- Security vulnerability assessment duplicated outside Cybersecurity.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [CM-01 — Production Change Management](Production_Change_Management.md)
- [OP-09 — Vendor Change Impact Assessment](Vendor_Release_and_Change_Assessment.md)
- [GOV-06 — Technology Risk Exception Management](../governance/Exception_Management.md)
