# Roles to Permission
## Purpose

This guide provides guidance on documenting and reviewing the roles in a system so that each role is defined, justified, approved by an accountable owner, limited to the permissions its purpose requires, and supported by retained evidence.

## Roles inventory

An inventory of all roles in each system should be maintained, recording the permissions, purpose, and approval details of each role.

### What to record

## Roles inventory

An inventory of all roles in each system should be maintained, including built-in roles and roles with no users assigned, recording the permissions, purpose, and approval details of each role.

### What to record

| Field | Description |
| --- | --- |
| Role name | The name of the role as it appears in the source system |
| Description | What the role can do (see [Writing role descriptions](#writing-role-descriptions)) |
| Reason needed | The function the role supports and why the access is required |
| Privileged | Whether the role grants privileged access |
| Role approver | The person accountable for the role, with sufficient knowledge of it to judge whether its permissions are appropriate |
| Delegate | The person who acts for the role approver when the approver is unavailable |

The inventory should include every role defined in the system, including built-in or default roles and roles with no users assigned. Where the system allows permissions to be granted directly to a user outside a role, those permissions should be identified and recorded alongside the inventory.

The role approver should have sufficient knowledge of the role and the function it supports to judge whether its permissions are appropriate.

### Keeping the inventory current

The inventory should be reviewed in full at least annually through the [roles to permissions review](#annual-roles-to-permissions-review), and individual entries should be updated as changes occur, including when:

- A role is added or removed
- The permissions within a role change
- The reason the role is needed changes
- The role approver or delegate changes

### Evidence to retain

- Roles inventory
- Role listing from the source system that supports the inventory (see [Obtaining the role listing](#obtaining-the-role-listing))

## Writing role descriptions

Each role description should state what the role can do in the system clearly enough that a reader without knowledge of the system can understand the access it grants.

### What a description should cover

- The actions the role can perform, such as view, create, modify, delete, approve, or administer
- The data, functions, or areas of the system those actions apply to
- Any privileged capability, such as managing users, changing configuration, or modifying security settings
- Any capability that allows the role holder to both initiate and approve the same activity
- Any limits on the role, such as read-only access or restriction to a specific area of the system

### What to avoid

- Restating the role name as the description
- Terms that do not describe the access granted, such as "full access", "standard user", or "as required"
- Describing who holds the role in place of what the role can do
- Technical permission names without an explanation of what they allow

### Reason needed

The reason a role is needed should identify who the role supports and the activity that requires the access, in enough detail for the role approver to judge whether its permissions are still required.

### Examples

| Role | Weak description | Strong description |
| --- | --- | --- |
| AP_Clerk | Accounts payable user | Can create and modify vendor invoices. Cannot approve invoices, release payments, or modify vendor master data. |
| DB_Admin | Full access to the database | Can create, modify, and delete database objects, manage logins and permissions, and change server configuration. Privileged. |
| Report_Viewer | Standard read access | Can view and export financial reports. Cannot modify report definitions or underlying data. |

### Consistency with the source system

Each description should reflect the permissions shown in the role listing from the source system (see [Obtaining the role listing](#obtaining-the-role-listing)).

## Obtaining the role listing

The role listing should be obtained directly from the source system and should show every role and the permissions each role grants.

### Purchased applications

- The listing should be exported from the application using its built-in role or permission report where one is available.
- Where the application has no export, the listing should be obtained by querying the underlying tables that hold roles and permissions, or by capturing the role configuration screens for each role.
- Vendor documentation may be used to explain what a permission allows, but should not replace the listing from the application.

### In-house developed applications

- The listing should be taken from the code and configuration that define roles and permissions, such as role definitions, permission checks, and role tables in the application database.
- The code reviewed should be the version deployed to production.
- Permissions enforced in code that are not visible in a role table or configuration file should be identified and included.

### Databases and platforms

- The listing should be obtained by querying the system for its roles and the permissions granted to each, including built-in roles.
- Roles nested within other roles should be shown so that the full set of permissions each role grants is visible.

### Completeness and accuracy

- The listing should be retained in the form it was produced, without manual edits.
- The query, report, or steps used to produce the listing should be recorded so that it can be reproduced.
- A screenshot should be captured showing the source system, the query or report being run, and the date and time.

### Evidence to retain

- Role listing exported from the source system
- Query, report name, or code location used to produce the listing
- Screenshot showing the source system and the date and time the listing was produced
- For in-house developed applications, the code and configuration reviewed and the version or commit it was taken from

## Annual roles to permissions review

The roles inventory should be reviewed annually against a current role listing from the source system to confirm that each role remains needed and grants only the permissions its purpose requires.

### Preparing the review

- A current role listing should be obtained for the review (see [Obtaining the role listing](#obtaining-the-role-listing)).
- The listing should be compared to the roles inventory.
- Roles in the listing that are not in the inventory, and roles in the inventory that are no longer in the listing, should be investigated and resolved.

### What to review

Each role should be reviewed by its role approver or delegate, who should confirm that:

- The role is still needed
- The permissions in the role are appropriate to the reason it is needed
- The description accurately reflects the permissions in the listing
- The privileged designation is correct
- The role approver and delegate are current

It is recommended that roles with no users assigned are assessed for removal.

### Observations

- A role that is no longer needed, or a permission that is not appropriate to the role, should be recorded as an observation.
- Removal of a role or permission should follow the firmwide change management process (see [Changes to roles](#changes-to-roles)).
- The roles inventory should be updated to reflect the outcome of the review.

### Evidence to retain

- Role listing from the source system used for the review, with its completeness and accuracy evidence
- Comparison of the role listing to the roles inventory, including how differences were resolved
- Confirmation from each role approver or delegate, showing the reviewer, the date, and the outcome for each role
- Observations raised and evidence of their resolution
- Updated roles inventory




## Changes to roles

New roles, changes to the permissions within a role, and removal of a role should follow the firmwide change management process.

### What a change should include

- Approval from the role approver or delegate before the change is made
- For a new role, a completed inventory entry, including its description, reason needed, role approver, and delegate
- For a change to permissions, the permissions being added or removed and the reason for the change
- For a new role or a change to permissions, an assessment of whether the change introduces a conflict, with the conflict matrix updated where it does
- For removal of a role, confirmation that no users remain assigned to it

### Updating the inventory

The roles inventory should be updated when the change is made, so that the description and privileged designation reflect the role as it exists in the source system.

### Evidence to retain

- Change record, including the approval from the role approver or delegate
- Updated roles inventory entry