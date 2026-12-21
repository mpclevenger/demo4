# Control Catalog Crosswalk

The completed Technology Risk Control Catalog is the authoritative baseline. This crosswalk maps its 43 control records to the revised playbooks; it does not confirm applicability or implementation for any technology. Three Cybersecurity entries are referrals, two are Business-owned and one is Data Governance-owned. Management-facing RCMs determine applicable scope and any approved operational overrides.

| Control ID | Control Name | Recommended Frequency | Oversight | Playbook |
|---|---|---|---|---|
| AM-01 | Access Provisioning | As needed | Technology Risk | [Access Provisioning](playbooks/access/Access_Provisioning_and_Authorization.md) |
| AM-02 | Access Deprovisioning | As needed | Technology Risk | [Access Deprovisioning](playbooks/access/Access_Removal.md) |
| AM-03 | User Access Review | Quarterly | Technology Risk | [User Access Review](playbooks/access/User_Access_Review.md) |
| AM-04 | Emergency and Break-Glass Access | As needed | Technology Risk | [Emergency and Break-Glass Access](playbooks/access/Alternative_and_Break_Glass_Access.md) |
| AM-05 | Non-Human Identity Management | As needed | Technology Risk | [Non-Human Identity Management](playbooks/access/Non_Human_Identity_Management.md) |
| AM-06 | Non-Human Identity Review | Annual | Technology Risk | [Non-Human Identity Review](playbooks/access/Non_Human_Identity_Management.md) |
| AM-07 | Roles-to-Permissions Review | Annual | Technology Risk | [Roles-to-Permissions Review](playbooks/access/Roles_to_Permissions_Review.md) |
| AM-08 | Non-Human Identity Credential Rotation | Semiannual | Technology Risk | [Non-Human Identity Credential Rotation](playbooks/access/Non_Human_Identity_Credential_Rotation.md) |
| CM-01 | Production Change Management | As needed | Technology Risk | [Production Change Management](playbooks/change-and-configuration/Production_Change_Management.md) |
| CM-02 | Production Change Monitoring | Quarterly | Technology Risk | [Production Change Monitoring](playbooks/change-and-configuration/Unauthorized_Change_Detection.md) |
| CM-03 | Change Segregation of Duties | Quarterly | Technology Risk | [Change Segregation of Duties](playbooks/change-and-configuration/Change_Segregation_of_Duties.md) |
| CM-04 | Emergency Change Management | As needed | Technology Risk | [Emergency Change Management](playbooks/change-and-configuration/Emergency_Change_Management.md) |
| CM-05 | Environment Segregation | As needed | Technology Risk | [Environment Segregation](playbooks/change-and-configuration/Environment_and_Resource_Segregation.md) |
| CM-06 | Configuration Compliance | As needed | Technology Risk | [Configuration Compliance](playbooks/change-and-configuration/Configuration_Baselines_and_Compliance.md) |
| OP-01 | System Logging and Reliability | Continuous | Technology Risk | [System Logging and Reliability](playbooks/operations-and-resilience/Audit_Logging_and_Reliability.md) |
| OP-02 | Job and Workflow Monitoring | Continuous | Technology Risk | [Job and Workflow Monitoring](playbooks/operations-and-resilience/Automated_Job_and_Workload_Monitoring.md) |
| OP-03 | Service Health and Availability Monitoring | Continuous | Technology Risk | [Service Health and Availability Monitoring](playbooks/operations-and-resilience/Platform_Health_and_Availability_Monitoring.md) |
| OP-04 | Capacity Management | Quarterly | Technology Risk | [Capacity Management](playbooks/operations-and-resilience/Capacity_and_Performance_Management.md) |
| OP-05 | Service Level and Error Budget Management | Continuous | Technology Risk | [Service Level and Error Budget Management](playbooks/operations-and-resilience/Service_Level_and_Error_Budget_Management.md) (new reference) |
| OP-06 | Incident Management | As needed | Technology Risk | [Incident Management](playbooks/operations-and-resilience/Incident_Management.md) |
| OP-07 | Problem Management | As needed | Technology Risk | [Problem Management](playbooks/operations-and-resilience/Problem_Management.md) |
| OP-08 | Technology Version and Support Management | Quarterly | Technology Risk | [Technology Version and Support Management](playbooks/change-and-configuration/Technology_Lifecycle_Management.md) |
| OP-09 | Vendor Change Impact Assessment | As needed | Technology Risk | [Vendor Change Impact Assessment](playbooks/change-and-configuration/Vendor_Release_and_Change_Assessment.md) |
| BR-01 | Backup Management | Continuous | Technology Risk | [Backup Management](playbooks/operations-and-resilience/Backup_and_Data_Recoverability.md) |
| BR-02 | Disaster Recovery Planning | Annual | Technology Risk | [Disaster Recovery Planning](playbooks/operations-and-resilience/Recovery_and_Continuity_Planning.md) |
| BR-03 | Disaster Recovery Testing | Per firmwide requirements | Technology Risk | [Disaster Recovery Testing](playbooks/operations-and-resilience/Recovery_and_Resilience_Testing.md) |
| BR-04 | Backup Restoration Testing | Annually or per firmwide requirements | Technology Risk | [Backup Restoration Testing](playbooks/operations-and-resilience/Backup_Restoration_Testing.md) (new reference) |
| DM-01 | Data Transfer Reconciliation | Risk-based, aligned with transfer frequency and criticality | Technology Risk | [Data Transfer Reconciliation](playbooks/data-and-security/Source_to_Target_Reconciliation.md) |
| DM-02 | Data Quality Management | Based on business requirements and data criticality | Business | [Data Quality Management](playbooks/data-and-security/Data_Quality_Management.md) |
| DM-03 | Business Output Validation | As needed | Business | [Business Output Validation](playbooks/data-and-security/Published_Output_Validation.md) |
| DM-04 | Data Retention and Disposal | Upon implementation, material change and periodic review | Technology Risk | [Data Retention and Disposal](playbooks/data-and-security/Data_Retention_and_Disposal.md) |
| DM-05 | Data Governance Compliance | Per enterprise data governance requirements | Data Governance | [Data Governance Compliance](playbooks/data-and-security/Data_Governance_Coverage.md) |
| DM-06 | Direct Data Modifications | Ongoing restrictions; risk-based periodic review | Technology Risk | [Direct Data Modifications](playbooks/data-and-security/Direct_Data_Modifications.md) (new reference) |
| GOV-01 | Technology Ownership and Accountability | As needed | Technology Risk | [Technology Ownership and Accountability](playbooks/governance/Platform_Ownership_and_Shared_Responsibility.md) |
| GOV-02 | Technology Asset Inventory Management | Ongoing maintenance and periodic reconciliation per firmwide requirements | Technology Risk | [Technology Asset Inventory Management](playbooks/governance/Resource_Inventory_Completeness_and_Ownership.md) |
| GOV-03 | Annual Technology Inventory Attestation | Annual | Technology Risk | [Annual Technology Inventory Attestation](playbooks/governance/Annual_Technology_Inventory_Attestation.md) (new reference) |
| GOV-04 | Technology Onboarding and Readiness | As needed | Technology Risk | [Technology Onboarding and Readiness](playbooks/governance/Resource_and_Workload_Onboarding.md) |
| GOV-05 | Technology Decommissioning | As needed | Technology Risk | [Technology Decommissioning](playbooks/governance/Resource_Retirement_and_Decommissioning.md) |
| GOV-06 | Technology Risk Exception Management | As needed | Technology Risk | [Technology Risk Exception Management](playbooks/governance/Exception_Management.md) |
| GOV-07 | Third-Party Technology Control Responsibilities | Annual | Technology Risk | [Third-Party Technology Control Responsibilities](playbooks/governance/Third_Party_Assurance.md) |
| SEC-01 | Artifact and Image Security | Per Cybersecurity requirements | Cybersecurity | [Artifact and Image Security](playbooks/data-and-security/Artifact_and_Image_Security.md) |
| SEC-02 | Network Segmentation and Restrictions | Per Cybersecurity requirements | Cybersecurity | [Network Segmentation and Restrictions](playbooks/data-and-security/Network_Segmentation_and_Restrictions.md) |
| SEC-03 | Secrets and Credential Protection | Per Cybersecurity requirements | Cybersecurity | [Secrets and Credential Protection](playbooks/data-and-security/Secrets_and_Credential_Protection.md) |

## Reference updates

The completed workbook has blank playbook references for the following controls. The new pages are available at these relative paths; the workbook has not been changed.

| Control ID | Relative Playbook Reference |
|---|---|
| OP-05 | `playbooks/operations-and-resilience/Service_Level_and_Error_Budget_Management/` |
| BR-04 | `playbooks/operations-and-resilience/Backup_Restoration_Testing/` |
| DM-06 | `playbooks/data-and-security/Direct_Data_Modifications/` |
| GOV-03 | `playbooks/governance/Annual_Technology_Inventory_Attestation/` |

AM-05 and AM-06 retain the same existing link. OP-01 retains its existing file path for compatibility; the page title is System Logging and Reliability.

## Retired standalone pages

The following pages are superseded by controls in the revised catalog. Their previous source remains available in the prior version of the library.

| Previous page | Current coverage |
|---|---|
| Resource Consumption Management | OP-04, OP-05 |
| Platform Standards | GOV-01 |
| Workload Security Policy Enforcement | SEC-01/SEC-02 as applicable; Cybersecurity referral, no standalone Technology Risk control |
| Underlying Resource Access | AM-01, AM-03, AM-07, DM-06 |
| Compute Configuration Management | CM-06 |
| Platform Administrative Access | AM-01, AM-03, AM-04, AM-07 |
| Access Assignment Reconciliation | AM-03 |

The historical source RCM crosswalk and prior review are retained outside the active site in historical/. Do not use their prior identifiers as the current catalog.
