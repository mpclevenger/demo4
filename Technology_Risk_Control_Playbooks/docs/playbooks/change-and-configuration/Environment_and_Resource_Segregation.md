# Environment Segregation

**Control ID:** CM-05  
**Domain:** Change and Configuration Management  
**Recommended Frequency:** As needed  
**Oversight:** Technology Risk

## Purpose and Applicability

Management establishes and maintains logical or physical segregation between production and non-production environments to restrict unauthorized or unintended changes, processing and interactions that could adversely affect production.

Management validates the effectiveness of segregation at implementation, following material changes and at established periodic review intervals. Segregation mechanisms remain in operation between these validation activities.

This control applies to relevant technology layers, including infrastructure, workspaces, compute resources, data stores, deployment mechanisms and shared management services.

Shared infrastructure or management services do not, by themselves, constitute a control deficiency. Management evaluates dependencies and demonstrates that applicable logical or physical segregation mechanisms adequately address risks to production.

Management may leverage existing firmwide processes where they address the applicable control requirements.

## Control Design

Management should address the following when establishing or evaluating environment segregation.

| Design Consideration | Practice |
|---|---|
| Environment Identification | Identify and classify applicable production and non-production resources. Document their purpose, boundaries and dependencies using existing inventory and architecture information where available. |
| Infrastructure and Workspaces | Identify shared hosts, clusters, cloud accounts, workspaces and compute resources. Establish logical or physical separation appropriate to the technology, risk and firmwide requirements. |
| Access and Identities | Evaluate whether non-production users, workloads, service accounts or other identities can modify production resources outside established authorization mechanisms. Consider effective and inherited permissions and alternative access paths. |
| Data and Storage | Identify shared databases, storage, data paths and permitted cross-environment interactions. Restrict unauthorized or unintended production data modifications. Apply established data handling requirements where production data is used outside production. |
| Deployment | Establish deployment boundaries appropriate to each environment. Assess whether deployment mechanisms and their identities can unintentionally target production or bypass established change management requirements. |
| Shared Management Services | Evaluate whether shared control planes, administrative services, deployment services or configuration mechanisms allow non-production activity to modify or disrupt production. Document authorized cross-environment interactions and applicable restrictions. |
| Resource Isolation | Consider whether non-production workloads could exhaust shared capacity or adversely affect production processing. Assess applicable resource isolation, quotas or other mechanisms and leverage capacity management under OP-04. |
| Network Boundaries | Consider established connectivity restrictions where they support environment segregation. Cybersecurity retains oversight of network security and segmentation requirements under SEC-02. |
| Validation | Establish how management will validate actual segregation configurations and demonstrate that the intended boundaries operate as designed. Leverage existing reliable testing, configuration assessments or access evidence where appropriate. Perform validation at implementation, following material changes and at established periodic intervals. |
| Exception Management | Evaluate the risks associated with ineffective or missing segregation mechanisms, remediate identified deviations or obtain approved exceptions in accordance with firmwide requirements. |

### Illustrative Application: Kubernetes

Where production and non-production workloads share a Kubernetes platform, management should consider cluster and namespace boundaries, effective user and workload permissions, deployment restrictions, shared storage and secrets, administrative access and resource isolation. Naming conventions or separate namespaces alone do not demonstrate effective segregation.

Separate clusters may be appropriate based on the risk, architecture and applicable firmwide requirements. Management may leverage effective logical separation where it demonstrates that the applicable risks are addressed. Credential protection and network security requirements remain with Cybersecurity.

## Control Execution

### Identify the boundary to validate

The platform owner and application owner agree which interactions are permitted. Record the source environment, identity, destination, allowed action and enforcement mechanism. Use the scenarios below to select checks relevant to the architecture.

=== "Separate environments"

    Trace shared administrative roles, deployment credentials and data connections across accounts or workspaces. Verify which production resources a non-production identity can actually reach.

=== "Shared infrastructure"

    Examine effective permissions, tenant or namespace boundaries, storage access and capacity limits. Confirm that a non-production workload cannot overwrite production data or consume resources beyond its allocation.

=== "Shared delivery services"

    Examine which identities can select a production target, retrieve production credentials or change the release workflow. Confirm that production restrictions still apply when a non-production user initiates a job.

Use effective permission reports, policy simulations or approved non-disruptive validation. Compare a permitted action and a prohibited action with their expected results. Coordinate network security assessment with Cybersecurity.

### Validate the environment boundaries

1. Identify the applicable production and non-production environments and resources, including their dependencies, shared components and authorized cross-environment interactions. Document the intended separation requirements.
2. Implement appropriate logical or physical segregation mechanisms across applicable layers. Evaluate the risks arising from shared components and the mechanisms that address those risks.
3. Validate the actual configurations and effectiveness of the intended separation boundaries, including applicable access, deployment, data, management and shared-resource restrictions. Use existing reliable configuration assessments, access reviews and controlled validation activities where they demonstrate the relevant requirements. Avoid disruptive validation in production.
4. Document the results and assess exposure arising from missing, ineffective or unintended cross-environment permissions or interactions. Remediate identified gaps or obtain approved exceptions in accordance with firmwide requirements.
5. Maintain the segregation mechanisms, apply established change management requirements to changes affecting their configuration, and reassess them following material changes and at established periodic review intervals. Retain review results and track outstanding actions to resolution.

The ongoing operation of segregation mechanisms is distinct from the timing of validation. Management does not need to repeat existing assessments where their evidence demonstrably covers the applicable separation requirements.

### Resolve unexpected access

If a staging identity can modify production storage, restrict the unintended capability, identify the period of exposure and review available activity. Involve the resource owner to assess impact. Trace production changes through CM-02 and verify the corrected boundary before closing the action.

## Evidence Expectations

Retain records demonstrating the intended environment boundaries, that the segregation mechanisms are implemented and operating as designed, and that identified gaps are addressed.

### Design Evidence

Maintain current documentation describing:

- Production and non-production environments, their applicable resources, dependencies and shared components.
- The intended logical or physical segregation, authorized cross-environment interactions and applicable firmwide requirements.
- The risks associated with shared components and the applicable segregation or mitigating mechanisms.
- Validation methods, responsible personnel and the events and periodic intervals that trigger validation.

### Execution Evidence

Retain records identifying:

- The applicable environments and resources assessed, including relevant source-system inventories and environment mappings.
- Actual segregation configurations, effective permissions or other reliable system records demonstrating implementation across the applicable layers.
- The validation performed against intended boundaries, including relevant access, deployment, data, administrative and shared-resource restrictions, and the results.
- The assessment of shared infrastructure or management services and supporting evidence of applicable mitigation.
- The validation or review date, reviewer and conclusion, including relevant implementation or material change records.
- Identified deviations, required corrective actions, evidence of remediation and any approved exceptions or outstanding actions.

Management may leverage existing configuration assessments, access reviews, deployment controls and implementation testing where those records demonstrate the applicable requirements. Architecture documentation supports the intended design; it does not alone demonstrate that the segregation mechanisms operate effectively. Separate documentation is not necessary where existing records provide the required evidence. Retain evidence in accordance with firmwide retention requirements.

## Common Implementation Gaps

- Production and non-production resources are not clearly identified or classified.
- Segregation is based only on naming conventions, workspace names or namespaces.
- Non-production identities or workloads can modify production resources outside established authorization mechanisms.
- Shared management services or deployment pipelines allow unintended production changes.
- Shared data stores permit unauthorized or unintended production modifications.
- Non-production workloads can exhaust shared resources and disrupt production.
- Architecture diagrams are relied upon without validating actual configuration and effectiveness.
- Segregation is not reassessed following material changes or at established review intervals.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [AM-09 — Roles-to-Permissions Review](../access/Roles_to_Permissions_Review.md)
- [CM-01 — Production Change Management](Production_Change_Management.md)
- [CM-03 — Change Segregation of Duties](Change_Segregation_of_Duties.md)
- [CM-06 — Configuration Compliance](Configuration_Baselines_and_Compliance.md)
- [OP-04 — Capacity Management](../operations-and-resilience/Capacity_and_Performance_Management.md)
- [DM-06 — Direct Data Modifications](../data-and-security/Direct_Data_Modifications.md)
- [SEC-02 — Network Segmentation and Restrictions](../data-and-security/Network_Segmentation_and_Restrictions.md)
