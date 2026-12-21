# RCM coverage crosswalk

**Source baselines:** Kubernetes management RCM (version 1) and Databricks management RCM (version 0), as saved at the time of preparation. Both are proposed control frameworks; this crosswalk does not confirm implementation or change the source matrices. Source cadences below are reproduced as written for traceability; generic playbooks use “As needed” for event-triggered work and defer recurring timing to the applicable RCM/approved firm requirements.

64 source controls are mapped to 44 playbooks; a source control may require multiple complementary playbooks. Shared objectives are consolidated without merging the source controls themselves.

## Source-specific requirements retained

- Kubernetes: fleet inventory must be independently reconciled and any cluster outside the designated management platform must be tracked and formally approved as an exception. The generic inventory playbook applies this principle to designated management mechanisms; retain the actual platform's explicit requirement. Databricks PG-01 specifies annual reconciliation against available platform records; independent corroboration is useful where feasible but is not an additional mandatory requirement imposed by the generic playbook.
- Kubernetes: routine interactive administrative access uses the firm's approved identity provider and MFA as stated in K8S-04. Apply authorized break-glass arrangements separately.
- Databricks PG-02: retain the explicit complete, appropriately approved onboarding request before granting user/group access and annual review of direct assignments against authorized provisioning records. Preauthorized automation in the generic access provisioning playbook is not by itself evidence that PG-02's onboarding request requirement is met. Use the approved request process unless the control owner confirms an authorized equivalent fulfills the RCM.
- Databricks CFG-02 and C-02: retain their quarterly verification/assessment requirements, not merely continuous restrictions. O-05: retain the annual assessment of logging configuration and coverage (Q3 timing shown in the RCM), distinct from ongoing logging collection.
- Kubernetes K8S-13/14: a preauthorized standard-change category is suitable only if applicable requirements explicitly allow it and appropriate testing, independent review and authorization remain demonstrable; do not treat categorization as a waiver.
- Kubernetes K8S-18–21: retain CS designation and coordinate directly with Cybersecurity to assess whether existing requirements and coverage are appropriate; do not treat these as assessed deficiencies.
- The playbooks' example evidence, roles and implementation patterns are recommendations; use approved enterprise procedures and system-specific ownership, standards, thresholds and timing.

## Kubernetes (28 controls)

| Control ID | Source control | Source frequency | Generic playbook(s) |
|---|---|---|---|
| K8S-01 | Platform Ownership and Shared Responsibility | Annually / As needed | [Platform Ownership and Shared Responsibility](playbooks/governance/Platform_Ownership_and_Shared_Responsibility.md) |
| K8S-02 | Cluster and Workload Lifecycle Management | As needed | [Resource and Workload Onboarding](playbooks/governance/Resource_and_Workload_Onboarding.md); [Resource Retirement and Decommissioning](playbooks/governance/Resource_Retirement_and_Decommissioning.md) |
| K8S-03 | Cluster Inventory Completeness and Accuracy | Quarterly / As needed | [Resource Inventory Completeness and Ownership](playbooks/governance/Resource_Inventory_Completeness_and_Ownership.md) |
| K8S-04 | Platform Administrative Access | Continuous | [Platform Administrative Access](playbooks/access/Platform_Administrative_Access.md) |
| K8S-05 | Cluster Configuration Baseline | As needed / Continuous or quarterly | [Configuration Baselines and Compliance](playbooks/change-and-configuration/Configuration_Baselines_and_Compliance.md) |
| K8S-06 | Platform Version and Lifecycle Management | Monthly / As needed | [Technology Lifecycle Management](playbooks/change-and-configuration/Technology_Lifecycle_Management.md) |
| K8S-07 | Access Provisioning and Authorization | As needed | [Access Provisioning and Authorization](playbooks/access/Access_Provisioning_and_Authorization.md) |
| K8S-08 | Access Removal | As needed | [Access Removal](playbooks/access/Access_Removal.md) |
| K8S-09 | User Access Review | Quarterly | [User Access Review](playbooks/access/User_Access_Review.md) |
| K8S-10 | Alternative and Break-Glass Access | Continuous / As needed | [Alternative and Break-Glass Access](playbooks/access/Alternative_and_Break_Glass_Access.md) |
| K8S-11 | Non-Human Identity Management | Quarterly / As needed | [Non-Human Identity Management](playbooks/access/Non_Human_Identity_Management.md) |
| K8S-12 | Roles-to-Permissions Review | Annually / As needed | [Roles-to-Permissions Review](playbooks/access/Roles_to_Permissions_Review.md) |
| K8S-13 | Workload Change Management | As needed | [Production Change Management](playbooks/change-and-configuration/Production_Change_Management.md) |
| K8S-14 | Platform Configuration Change Management | As needed | [Production Change Management](playbooks/change-and-configuration/Production_Change_Management.md) |
| K8S-15 | Emergency Change Management | As needed | [Emergency Change Management](playbooks/change-and-configuration/Emergency_Change_Management.md) |
| K8S-16 | Unauthorized Change Detection | Continuous or Monthly / As needed | [Unauthorized Change Detection](playbooks/change-and-configuration/Unauthorized_Change_Detection.md) |
| K8S-17 | Environment Separation | Continuous | [Environment and Resource Segregation](playbooks/change-and-configuration/Environment_and_Resource_Segregation.md) |
| K8S-18 | Network Segmentation and Restrictions | Continuous | [Network Segmentation and Restrictions](playbooks/data-and-security/Network_Segmentation_and_Restrictions.md) |
| K8S-19 | Secrets and Credential Protection | Continuous / As needed | [Secrets and Credential Protection](playbooks/data-and-security/Secrets_and_Credential_Protection.md) |
| K8S-20 | Container Image Security | As needed | [Artifact and Image Security](playbooks/data-and-security/Artifact_and_Image_Security.md) |
| K8S-21 | Workload Security Policy Enforcement | Continuous | [Workload Security Policy Enforcement](playbooks/data-and-security/Workload_Security_Policy_Enforcement.md) |
| K8S-22 | Audit Logging and Collection | Continuous | [Audit Logging and Reliability](playbooks/operations-and-resilience/Audit_Logging_and_Reliability.md) |
| K8S-23 | Automated Job Monitoring | Continuous / As needed | [Automated Job and Workload Monitoring](playbooks/operations-and-resilience/Automated_Job_and_Workload_Monitoring.md) |
| K8S-24 | Operational Health and Incident Management | Continuous / As needed | [Platform Health and Availability Monitoring](playbooks/operations-and-resilience/Platform_Health_and_Availability_Monitoring.md); [Incident Management](playbooks/operations-and-resilience/Incident_Management.md) |
| K8S-25 | Capacity and Resource Management | Continuous / Periodic / As needed | [Capacity and Performance Management](playbooks/operations-and-resilience/Capacity_and_Performance_Management.md) |
| K8S-26 | Backup and Recovery | Continuous / Annually / As needed | [Backup and Data Recoverability](playbooks/operations-and-resilience/Backup_and_Data_Recoverability.md); [Recovery and Resilience Testing](playbooks/operations-and-resilience/Recovery_and_Resilience_Testing.md) |
| K8S-27 | Availability and Operational Resilience | Annually / As needed | [Recovery and Continuity Planning](playbooks/operations-and-resilience/Recovery_and_Continuity_Planning.md); [Recovery and Resilience Testing](playbooks/operations-and-resilience/Recovery_and_Resilience_Testing.md) |
| K8S-28 | Third-Party Service Assurance | Annually / As needed | [Third-Party Assurance](playbooks/governance/Third_Party_Assurance.md) |

## Databricks (36 controls)

| Control ID | Source control | Source frequency | Generic playbook(s) |
|---|---|---|---|
| PG-01 | Platform Inventory and Ownership | Ongoing; annual reconciliation | [Resource Inventory Completeness and Ownership](playbooks/governance/Resource_Inventory_Completeness_and_Ownership.md) |
| PG-02 | Platform User Onboarding | Per request; annual reconciliation | [Access Provisioning and Authorization](playbooks/access/Access_Provisioning_and_Authorization.md); [Access Assignment Reconciliation](playbooks/access/Access_Assignment_Reconciliation.md) |
| PG-03 | Workspace and Workload Onboarding | Per onboarding or material change | [Resource and Workload Onboarding](playbooks/governance/Resource_and_Workload_Onboarding.md) |
| PG-04 | Platform Standards | Annual; upon material change | [Platform Standards](playbooks/governance/Platform_Standards.md) |
| PG-05 | Platform Exception Management | Per exception; quarterly review | [Exception Management](playbooks/governance/Exception_Management.md) |
| PG-06 | Resource Retirement and Decommissioning | Per retirement | [Resource Retirement and Decommissioning](playbooks/governance/Resource_Retirement_and_Decommissioning.md) |
| IAM-01 | Access Provisioning and Modification | Per request | [Access Provisioning and Authorization](playbooks/access/Access_Provisioning_and_Authorization.md) |
| IAM-02 | Access Removal | Per event | [Access Removal](playbooks/access/Access_Removal.md) |
| IAM-03 | User Access Review | Quarterly | [User Access Review](playbooks/access/User_Access_Review.md) |
| IAM-04 | Roles-to-Permissions Review | Annual; per material change | [Roles-to-Permissions Review](playbooks/access/Roles_to_Permissions_Review.md) |
| IAM-05 | Nonhuman Identity Management | Per event; periodic review per enterprise requirements | [Non-Human Identity Management](playbooks/access/Non_Human_Identity_Management.md) |
| CFG-01 | Platform Configuration Compliance | Quarterly | [Configuration Baselines and Compliance](playbooks/change-and-configuration/Configuration_Baselines_and_Compliance.md) |
| CFG-02 | Environment and Resource Segregation | Continuous; quarterly verification | [Environment and Resource Segregation](playbooks/change-and-configuration/Environment_and_Resource_Segregation.md) |
| CFG-03 | Compute Configuration Management | Continuous | [Compute Configuration Management](playbooks/change-and-configuration/Compute_Configuration_Management.md) |
| LC-01 | Technology Lifecycle Management | Per enterprise requirements | [Technology Lifecycle Management](playbooks/change-and-configuration/Technology_Lifecycle_Management.md) |
| LC-02 | Vendor Release and Platform Change Assessment | Ongoing; per relevant announcement | [Vendor Release and Change Assessment](playbooks/change-and-configuration/Vendor_Release_and_Change_Assessment.md) |
| C-01 | Production Change Management | Per change | [Production Change Management](playbooks/change-and-configuration/Production_Change_Management.md); [Emergency Change Management](playbooks/change-and-configuration/Emergency_Change_Management.md) |
| C-02 | Change Segregation of Duties | Continuous; quarterly assessment | [Change Segregation of Duties](playbooks/change-and-configuration/Change_Segregation_of_Duties.md) |
| C-03 | Unauthorized Change Detection | Per enterprise requirements; confirm frequency | [Unauthorized Change Detection](playbooks/change-and-configuration/Unauthorized_Change_Detection.md) |
| O-01 | Platform Health and Availability Monitoring | Ongoing | [Platform Health and Availability Monitoring](playbooks/operations-and-resilience/Platform_Health_and_Availability_Monitoring.md) |
| O-02 | Workload Monitoring | Ongoing | [Automated Job and Workload Monitoring](playbooks/operations-and-resilience/Automated_Job_and_Workload_Monitoring.md) |
| O-03 | Incident Management | Per incident | [Incident Management](playbooks/operations-and-resilience/Incident_Management.md) |
| O-04 | Problem Management | Per qualifying problem | [Problem Management](playbooks/operations-and-resilience/Problem_Management.md) |
| O-05 | Audit Logging and Reliability | Annually | [Audit Logging and Reliability](playbooks/operations-and-resilience/Audit_Logging_and_Reliability.md) |
| R-01 | Recovery and Continuity Planning | Per enterprise requirements | [Recovery and Continuity Planning](playbooks/operations-and-resilience/Recovery_and_Continuity_Planning.md) |
| R-02 | Data Recoverability | Ongoing | [Backup and Data Recoverability](playbooks/operations-and-resilience/Backup_and_Data_Recoverability.md) |
| R-03 | Recovery Testing | Per enterprise requirements | [Recovery and Resilience Testing](playbooks/operations-and-resilience/Recovery_and_Resilience_Testing.md) |
| CAP-01 | Capacity and Performance Management | Ongoing | [Capacity and Performance Management](playbooks/operations-and-resilience/Capacity_and_Performance_Management.md) |
| CAP-02 | Resource Consumption Management | Ongoing; periodic review | [Resource Consumption Management](playbooks/operations-and-resilience/Resource_Consumption_Management.md) |
| DG-01 | Data Governance Coverage | Continuous; annual verification | [Data Governance Coverage](playbooks/data-and-security/Data_Governance_Coverage.md) |
| DG-02 | Underlying Storage Access | Continuous; annual assessment | [Underlying Resource Access](playbooks/data-and-security/Underlying_Resource_Access.md) |
| DG-03 | Data Retention and Disposal | Continuous; annual assessment | [Data Retention and Disposal](playbooks/data-and-security/Data_Retention_and_Disposal.md) |
| DP-01 | Source-to-Target Reconciliation | Per transfer frequency and criticality | [Source-to-Target Reconciliation](playbooks/data-and-security/Source_to_Target_Reconciliation.md) |
| DP-02 | Data Quality Management | Per data criticality and business requirements | [Data Quality Management](playbooks/data-and-security/Data_Quality_Management.md) |
| VC-01 | Published Output Validation | Before publication or material modification | [Published Output Validation](playbooks/data-and-security/Published_Output_Validation.md) |
| TPD-01 | Third-Party Assurance | Per enterprise requirements | [Third-Party Assurance](playbooks/governance/Third_Party_Assurance.md) |
