# Password Management Review

**Control ID:** AM-05  
**Domain:** Access Management  
**Recommended Frequency:** Annual  
**Oversight:** Technology Risk

## Purpose and Applicability

Management annually reviews the password settings and practices that apply to the technology against the firmwide **Access Control Standard**. The reviewer identifies where a user or service can authenticate with a password and confirms which requirements each access path enforces.

<!-- Replace the bold Access Control Standard reference above with the firmwide link before publication. -->

Include standard, privileged, local, emergency and non-human accounts across applicable technology layers. Consider administrative consoles, databases, infrastructure, management tools and recovery interfaces, even when users normally sign in through enterprise single sign-on (SSO).

Review password requirements for non-human accounts here. Use AM-07 to assess actual credential rotation dates and AM-08 to recertify identity ownership, continued need and permissions.

!!! warning "Review settings without collecting passwords"
    Use policy settings, account metadata and approved validation results. Never request passwords or retain password hashes, reset links or other credential values in review evidence.

## Control Design

| Responsibility | What to establish |
|---|---|
| Technology owner | Identify authentication paths, account types, responsible teams and any reliance on enterprise authentication. |
| IAM or platform administrator | Identify where password rules are enforced, how policies apply to accounts and where local settings can override them. |
| Reviewer | Identify the applicable standard version, review criteria, sources of evidence and process for recording deviations. |
| Cybersecurity | Refer questions about interpretation, credential protection and exceptions through the applicable firmwide process. |

Use the standard in effect for the review. Consider length, complexity, history, expiration, lockout, initial password handling and reset procedures where applicable. Apply the requirements for each account type. Avoid copying policy thresholds into the playbook.

## Control Execution

### Establish the review population

1. Identify the technology, environments and review date. Record the version and effective date of the Access Control Standard used.
2. Compare the technology inventory and authentication architecture with actual authentication settings and account listings. Identify alternate sign-in paths, local administrators, service accounts and emergency accounts.
3. Group accounts only where the same effective policy and enforcement mechanism apply. Identify overrides, exemptions and accounts outside the default policy.
4. Assign each group to the appropriate review method below. A single application may require all three.

### Review each authentication method

=== "Enterprise-managed passwords"

    ### Confirm where authentication occurs

    The application owner identifies the service that authenticates each production account group. Retain a dated configuration export or screenshot showing the production application, enabled sign-in method and provider. Where configuration alone leaves the path unclear, corroborate it with a representative sign-in record or confirmation from IAM.

    | Sign-in path | What the application owner retains |
    |---|---|
    | Active Directory (AD) | Show the application's active Windows or directory authentication settings and the domain used. For integrated Windows authentication, link the application or server configuration to the AD domain that authenticates the users. Domain membership alone does not establish how the application authenticates users. |
    | Direct Microsoft Entra ID integration | Show the enabled production connection in the application and the corresponding enterprise application in Entra. Match the tenant and application ID or SAML entity ID. If the application settings are vendor-managed, use the Entra configuration and an application-specific sign-in record to substantiate the connection. |
    | Other SAML or OpenID Connect providers | Match the application's trusted issuer and entity ID or client ID to the identity provider's production configuration. |
    | LDAP or LDAPS | Show the configured directory endpoint and the setting that uses the directory to authenticate users. A connection used only to search the directory or synchronize groups does not demonstrate password validation. |

    ### Confirm which password requirements the enterprise review covers

    1. Identify the users and account groups covered by the connection. Check whether users can bypass it through native sign-in, a separate administrator console, recovery access or another login route.
    2. Obtain the current IAM assessment reference, review date, scope and conclusion. Match the covered service, domain or tenant and account population to the application evidence. Check whether any exceptions affect the application.
    3. For hybrid or federated sign-in, confirm with IAM where passwords are validated and where password rules are enforced. An Entra sign-in can involve an upstream directory. Record which assessment covers each applicable requirement.
    4. Reference IAM's results for the requirements it assessed. The application owner does not need to repeat the underlying AD or Entra policy review when coverage is demonstrated. Review remaining paths separately and record unsupported conclusions as **Unable to verify**.

    !!! warning "Provisioning and authentication are different"
        A SailPoint listing, an AD group or an Entra enterprise application entry can demonstrate account integration. By itself, it cannot establish which service authenticates a production sign-in.

    !!! example "What to retain for an AD-backed application"
        The owner retains the production authentication settings showing the AD domain, identifies the account groups using that path and references IAM's assessment for the same domain and groups. Two local emergency accounts use a separate password policy. The owner reviews those settings under the local method.

=== "Locally managed passwords"

    1. Obtain the effective settings from the application, operating system, database or other system that validates the password.
    2. Compare actual values with each applicable requirement. Check inherited settings, policy precedence and exceptions such as accounts configured to bypass expiration.
    3. Where a requirement depends on a manual process, inspect the procedure and relevant records. For example, confirm how the support team verifies identity before a password reset.
    4. Record each result and reference the supporting setting or process record. Treat missing evidence as an open item.

=== "Passwordless or mixed access"

    1. Confirm how the account authenticates and whether it also accepts a password through another interface.
    2. Check fallback, recovery and administrator access. Apply the enterprise or local review steps to any remaining password paths.
    3. Where password authentication is unavailable, retain the configuration or equivalent evidence supporting that conclusion. Limit the exclusion to the verified account group and path.

!!! example "An application uses SSO but retains local administrators"
    The IAM assessment covers employee sign-in. Two emergency administrator accounts can still sign in through a native console. Reference the IAM assessment for employees and compare the console's effective password settings with the requirements applicable to those two accounts.

### Evaluate the results

For each requirement, record the account group, authentication path, standard reference, expected setting or practice, actual result and evidence reference.

| Result | Reviewer action |
|---|---|
| Meets requirement | Reference the evidence showing the requirement applies and operates as configured. |
| Deviation | Identify affected accounts, assess exposure and assign corrective action to an owner with a target date. |
| Approved exception | Verify the approval covers the specific accounts, requirement and review period. Confirm any required compensating controls and track expiration. |
| Not applicable | Document why the requirement does not apply and retain supporting evidence. |
| Unable to verify | Identify the missing evidence, seek an alternative source and escalate unresolved limitations. |

### Complete the review and follow up

The reviewer dates and signs the conclusion, identifies any unassessed paths and links outstanding actions to existing tracking records. Management follows applicable change procedures to correct settings. Verify the effective settings after correction before closing the action.

Retain the annual review and any later remediation results separately so the original condition remains clear.

## Evidence Expectations

### Design Evidence

- Link to the Access Control Standard and the method for identifying applicable requirements.
- Authentication paths, account groups, policy sources and responsible teams.
- Review procedures, including how the reviewer assesses enterprise coverage and local overrides.

### Execution Evidence

- Review date, standard version and the population of systems, authentication paths and account groups reviewed.
- Source reports or configuration records showing effective settings, policy assignments and exclusions. Retain extraction dates, scope and checks supporting completeness and accuracy.
- Dated production connection settings and matching provider details, including the applicable domain, tenant or application identifier. Retain supporting sign-in records or IAM confirmation where needed.
- The IAM assessment reference, date, scope and conclusion, the account groups covered and results for any separate sign-in paths. Redact credentials, tokens, client secrets and unrelated personal information.
- Requirement-by-requirement results, reviewer sign-off, approved exceptions, outstanding actions and verification of corrections.

Use existing records where they support the conclusion. Retain evidence in accordance with firmwide requirements.

## Common Implementation Gaps

- The reviewer accepts SSO coverage without checking native or emergency login.
- A default policy appears compliant, but an account-specific setting takes precedence.
- The team treats vault enrollment as proof of compliance with every password requirement.
- The reviewer accepts an expired exception or one covering a different account group.
- The team closes a finding after updating a template without verifying the live settings.

## Related Controls

- [AM-04 — Emergency and Break-Glass Access](Alternative_and_Break_Glass_Access.md)
- [AM-07 — Non-Human Identity Credential Rotation](Non_Human_Identity_Credential_Rotation.md)
- [AM-08 — Non-Human Identity Review](Non_Human_Identity_Management.md)
- [CM-06 — Configuration Compliance](../change-and-configuration/Configuration_Baselines_and_Compliance.md)
- [SEC-03 — Secrets and Credential Protection](../data-and-security/Secrets_and_Credential_Protection.md)
