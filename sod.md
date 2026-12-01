# Segregation of Duties

## Purpose

This guide describes how segregation of duties (SoD) conflicts should be defined, assessed and resolved, and the evidence to retain.

SoD should prevent one individual from holding a combination of access that allows an error or unauthorized action to occur without detection.

A combination of access that should not be held by one individual is referred to as a conflict.

## Types of SoD

This guide covers two types of SoD:

- Application SoD addresses conflicts between the functions a user can perform within an application, or across applications that support the same process
- Developer SoD addresses conflicts between developing or deploying an in-house developed application and holding access to its production environment

Responsibility for each type should be assigned as follows:

- Application SoD should be reviewed by the business team that owns the process, as the review requires knowledge of which functions conflict
- Developer SoD should be assessed by the team that develops and supports the application

Developer SoD must be assessed quarterly for in-house developed applications. An Application SoD review is recommended for all applications.

Conflicts should be defined in the SoD conflict matrix. See [SoD conflict matrix](#sod-conflict-matrix).

## SoD conflict matrix

A conflict matrix should be maintained for each application. The matrix records the combinations of access that should not be held by one individual.

The matrix should be built from the roles recorded in the [role inventory](roles.md), so that each role in the matrix can be traced to its description and permissions.

The following should be considered when identifying conflicts:

- Combinations of roles that allow one individual to initiate and approve the same action
- Combinations of roles that allow one individual to perform an action and to review or reconcile it
- A single role that contains a conflict within its own permissions
- Access held in another application that supports the same process
- Administration of user access combined with use of the application
- For in-house developed applications, development or deployment access combined with access to the production environment

Each conflict should be described clearly enough for a reviewer to understand the risk it presents.

The business team that owns the process should confirm the application conflicts. The team that develops and supports the application should confirm the developer conflicts.

A role that is added or changed should be assessed against the matrix. See [Keeping the matrix current](#keeping-the-matrix-current).

### Evidence to retain

- The conflict matrix used for each review
- Confirmation of the matrix by the business team and the development team


## Application SoD

An Application SoD review is recommended for each application. The review should be performed by the business team that owns the process.

### Access requests

It is recommended that each request for access be checked against the [SoD conflict matrix](#sod-conflict-matrix) before the access is granted, taking into account the access the user already holds.

### Review of existing access

The review should compare the access each user holds against the conflict matrix.

- A listing of users and their roles should be obtained from the application
- The listing obtained for the user access review may be used where it covers the same application and point in time
- Each account should be attributed to an individual, so that access held under more than one account is assessed together
- For in-house developed applications, the developer and deployer population should be obtained from the development team and compared against the listing. See [Developer and deployer population](#developer-and-deployer-population)
- Each conflict identified should be recorded and resolved. See [Resolving conflicts](#resolving-conflicts)

### Evidence to retain

- The user and role listing exported from the application, with a screenshot showing the source system and the date and time
- Support that the listing is complete and accurate
- The conflict matrix used for the review
- The developer and deployer population used, for in-house developed applications
- The results of the comparison, including each conflict identified
- The name of the reviewer and the date of the review

## Developer SoD for in-house developed applications

Developer SoD must be assessed quarterly for each in-house developed application.

The assessment should confirm that no individual who can develop or deploy the application also holds access that allows the production environment to be changed outside the firmwide change management process.

### Developer and deployer population

The population should include every individual who holds either of the following:

- Access to develop, meaning access to create or change code in the repository
- Deployment access to the repository, including access to approve or merge a change and to release it to production

The population should be obtained as follows:

- Access listings should be exported from the repository and the deployment tooling
- Group memberships, including nested groups, should be resolved to individual accounts
- Each account should be attributed to an individual

#### Admin accounts

Each individual in the population may hold additional accounts, including admin accounts. These accounts must be identified and included in the population.

- A query should be run to match the first and last name of each individual against the accounts in the directory
- The query must be run against both domains. The person running it should have read access to each domain, and the results should be combined
- Admin accounts are typically prefixed with adm. The prefix should not be relied on alone, as not all admin accounts follow it
- Each potential match should be confirmed or rejected manually, with the name of the person who confirmed it and the date recorded
- A name match may not identify an account that is not named for its owner. This limitation should be noted with the results, and any additional accounts known to the team should be added

Conflicts should be assessed for each individual across all of their accounts, not for each account separately.

#### Evidence to retain

- The access listings exported from the repository and the deployment tooling, with a screenshot showing the source system and the date and time
- Support that the listings are complete and accurate, including the resolution of group memberships
- The query used to identify admin accounts and its unedited output from each domain
- The record of confirmed and rejected matches, with the name of the person who confirmed them and the date
- The final population, showing each individual and all of their accounts

### Access paths

Each access path to the production environment should be assessed. For each path, a listing of who holds access should be obtained from the source system and compared against the [developer and deployer population](#developer-and-deployer-population).

The following applies to every path:

- Listings should be obtained for each production server, instance and database that supports the application
- Group memberships, including nested groups, should be resolved to individual accounts
- Access that allows data, code, configuration or access rights to be changed should be treated as a conflict when held by an individual in the population
- Read-only access should be recorded but is not a conflict

#### Windows OS

- Members of the local Administrators group on each server
- Members of any other local group that allows logon or administration, such as Remote Desktop Users
- Domain groups that grant administrative access to the servers

#### SQL Server instance level

- Logins on the instance, including Windows groups granted a login
- Members of server roles, such as sysadmin and securityadmin
- Server-level permissions granted directly to a login

#### Database level

- Database users and the login each is mapped to
- Members of database roles, such as db_owner, db_datawriter and db_ddladmin
- Permissions granted directly to a database user

#### Code repository and deployment tooling

- Repository settings that require a change to be approved by someone other than its author
- Accounts that can bypass those settings, such as repository administrators
- Accounts that can release to production

#### Job scheduler

- Accounts that can create, change or run jobs in production
- The listing obtained for the scheduler's user access review may be used

#### Service and shared accounts

- Accounts in the vault that hold access to the production environment
- Individuals who can check out each of those accounts
- Access held by an account should be attributed to each individual who can check it out

#### Access administration

- Individuals who can add members to the groups that grant access through any of the paths above

#### Evidence to retain

- The listing exported from each source system, with a screenshot showing the source system and the date and time
- Support that each listing is complete and accurate, including the resolution of group memberships
- The repository settings export, with a screenshot showing the source system and the date and time
- The list of servers, instances and databases that support the application, used to confirm that every listing was obtained

### Application layer

Access held within the application is not assessed as part of Developer SoD.

The exclusion is based on the following:

- A user of the application can perform only the functions the application is coded to allow
- A change to those functions requires a change to the code, which follows the firmwide change management process
- Access to the code and to its deployment is assessed through the [access paths](#access-paths)

### Performing the assessment

The assessment should compare the [developer and deployer population](#developer-and-deployer-population) against the listing for each of the [access paths](#access-paths).

- The population and the listings should be obtained as of the same point in time
- Every account attributed to an individual in the population should be compared against each listing
- Each match should be recorded with the individual, the account, the access path and the access held
- Each match should be determined to be a conflict or read-only access, with the basis for the determination recorded
- Each conflict is an observation and should be resolved. See [Resolving conflicts](#resolving-conflicts)
- An assessment with no conflicts should be recorded as such

An individual in the population should not assess their own access.


#### Evidence to retain

- The comparison of the population against each listing, including every match
- The determination for each match and its basis
- The conflicts identified
- The name of the person who performed the assessment and the date
- The evidence listed under [Developer and deployer population](#developer-and-deployer-population) and [Access paths](#access-paths)

## Resolving conflicts

Each conflict identified in an [Application SoD](#application-sod) review or a [Developer SoD](#developer-sod-for-in-house-developed-applications) assessment should be resolved and the resolution recorded.

### Removing access

Removal of one side of the conflict should be the first option considered.

- The access that is not required for the individual's role should be removed
- Removal should be confirmed by obtaining the listing again from the source system
- Where access is held through a group, the effect of the removal on other members of the group should be considered

### Mitigating controls

Where both sides of the conflict are required, a mitigating control should be in place for as long as the conflict exists.

- The mitigating control should address the specific risk the conflict presents
- The mitigating control should be performed by someone other than the individual who holds the conflict
- The conflict and its mitigating control should be recorded in the [SoD conflict matrix](#sod-conflict-matrix)

Examples of mitigating controls include:

- Access held through a vaulted account that requires approval before each checkout
- Independent review of the activity performed with the access
- Access granted for a limited period and removed when the need ends


### Evidence to retain

- The record of each conflict and how it was resolved
- For removed access, the listing exported from the source system after removal, with a screenshot showing the source system and the date and time
- For a developer conflict under exemption, the approved exemption, its expiry date and the planned long-term mitigation
- For a mitigating control, a description of the control and evidence that it operated during the period

## Keeping the matrix current

The [SoD conflict matrix](#sod-conflict-matrix) should be updated when the roles or access it is based on change.

- A new or changed role should follow the firmwide change management process
- A new or changed role should be assessed against the matrix before it is assigned, and the matrix updated where a new conflict arises
- The matrix should be reviewed alongside the annual roles to permissions review, so that it reflects the current [role inventory](roles.md)
- A change to the servers, instances or databases that support an in-house developed application should be reflected in the next Developer SoD assessment

### Evidence to retain

- The updated matrix, with the date of the review and the name of the reviewer
- The record of changes made to the matrix and the reason for each