# Backstage API cheatsheet

Working notes. Items marked **TO CONFIRM** have not been checked against the documentation yet.

## 1. Access: public vs authorized endpoint

| | Public endpoint | Authorized endpoint |
|---|---|---|
| Base path | `/api/catalog-export` | **TO CONFIRM** |
| Token needed | No | **TO CONFIRM** |
| Required headers | `x-app-name`, `x-app-email` | **TO CONFIRM** |
| Kinds returned | Domain and System only | **TO CONFIRM** |
| Fields returned | Only the "Entity (public view)" fields in section 3. Everything else is stripped. | **TO CONFIRM** |

### Required headers (public endpoint)

| Header | Value | Why |
|---|---|---|
| `x-app-name` | Name of your application or script | Used for audit logging |
| `x-app-email` | Your company email | Identifies who is calling |

### How to read it

- **Header**: a label sent along with a request. It is not part of the URL.
- **Stripped**: the field exists in Backstage but is removed before the response reaches you. A missing field on the public endpoint does not mean the data is missing in Backstage.

## 2. Public endpoint calls

Both are `GET` (read-only). Full URL = host + `/api/catalog-export` + the path below.

### 2a. List entities

```
GET /api/catalog-export/entities
```

| Item | Detail |
|---|---|
| Query parameter | `filters` (optional). Syntax: **TO CONFIRM** from the "filtering data" section |
| Returns | A JSON array of entities. An empty array `[]` when nothing matches |
| Paging | None. There is no page limit, so the whole result comes back in one response |

| Status | Meaning |
|---|---|
| 200 | Success. Body is an array of entities |
| 400 | Missing `x-app-name` or `x-app-email`, a non-company email, or a malformed filter |

### 2b. Get one entity by ID

```
GET /api/catalog-export/entities/by-name/:kind/:namespace/:name
```

The parts starting with `:` are placeholders you replace:

| Placeholder | Replace with |
|---|---|
| `:kind` | `Domain` or `System` |
| `:namespace` | `default` (always) |
| `:name` | The application ID or application service ID |

| Status | Meaning |
|---|---|
| 200 | Success. Body is one entity |
| 400 | Missing or invalid headers |
| 404 | No such entity. Body is an error message naming the kind/namespace/name |

### PowerShell

```powershell
$base = "https://<backstage host>/api/catalog-export"
$headers = @{
  'x-app-name'  = 'tech-risk-backstage-pull'
  'x-app-email' = 'you@company.com'
}

# Everything the public endpoint has
$all = Invoke-RestMethod "$base/entities" -Headers $headers

# One application
Invoke-RestMethod "$base/entities/by-name/Domain/default/<application ID>" -Headers $headers

# One application service
Invoke-RestMethod "$base/entities/by-name/System/default/<application service ID>" -Headers $headers
```

### Status codes in plain terms

- **200**: it worked.
- **400**: the server rejected what you sent (headers or filter). Not a permissions problem.
- **404**: the ID does not exist, or is not a Domain or System.

## 3. Entity (public view): the fields you get back

| Field | Type | Always present | Meaning |
|---|---|---|---|
| `kind` | string | yes | `Domain` (application) or `System` (application service) |
| `metadata.name` | string | yes | Application ID or application service ID |
| `metadata.namespace` | string | yes | Always `default` |
| `metadata.title` | string | no | Display name |
| `metadata.description` | string | no | Description |
| `metadata.annotations["abc/abc-subcategory"]` | string | no | FinOps subcategory |
| `spec.owner` | string | no | Owner (see below) |
| `spec.sbu` | string | no | Strategic business unit |
| `spec.department` | string | no | Department |
| `spec.orgHierarchy` | array of strings | no | Org hierarchy, ordered list. Applications only. Exact spelling of this field name: **TO CONFIRM** |
| `spec.domain` | string | no | ID of the parent application. Application services only |

**Fields with no value are left out of the response.** Treat every "no" field as possibly missing, and never assume a column is filled.

### Owner formats

| Owner is | `spec.owner` looks like |
|---|---|
| An AD group | `group:default/<group_name>` |
| A GitHub team | `group:<org_name>/<team_name>` |

The part before the `/` tells you which kind of owner it is: `default` means AD group, anything else is a GitHub org.

## 4. Applications and application services

| Concept | Kind | Filter that finds them | The entity's name is |
|---|---|---|---|
| Application | Domain | `kind=Domain,spec.type=application` | Application ID |
| Application service | System | `kind=System,spec.type=application-service` | Application service ID |

```
Group (owner)
   ^
   |  spec.owner
   |
Domain  (application)            name = application ID
   ^
   |  spec.domain = application ID   (optional field)
   |
System  (application service)    name = application service ID
```

- **Entity**: one record in the Backstage catalog.
- **Kind**: the category of record. Backstage's "Domain" is our "application". "System" is our "application service".
- **Full reference**: Backstage writes an entity as `kind:namespace/name`, for example `domain:default/<application ID>`.
- `spec.domain` is optional, so some application services may have no parent application recorded.

## 5. What the public endpoint covers

| Need | Public endpoint | Where from |
|---|---|---|
| Application ID and name | Yes | `metadata.name`, `metadata.title` |
| Application service ID and name | Yes | `metadata.name`, `metadata.title` |
| Application service to application link | Yes, where filled | `spec.domain` |
| Owning team | Yes, where filled | `spec.owner` |
| Business unit, department, org hierarchy | Yes, where filled | `spec.sbu`, `spec.department`, `spec.orgHierarchy` |
| Team members | No | Group and User entities are not returned |
| Components | No | Only Domain and System are returned |
| Repos | No. Use the infrastructure coverage API (section 6) | Not in the public view |
| Hosting and assets (on-prem vs cloud, VMs, accounts) | No. Likely the infrastructure coverage API (section 6), **TO CONFIRM** which types exist | Resources are not returned |
| Dependencies between application services | No | No relations or dependency fields in the public view |
| BCP tier, SOX flag, lifecycle, data sensitivity | No | Not in the public view |

## 6. Infrastructure coverage API

A separate API with a different base URL. It maps infrastructure (repos and other resources) to applications and application services.

**Auth:** every request must send `Authorization: Bearer <api-key>`.

| Call | Use it to |
|---|---|
| `GET /applications` | List applications and application services, including proposed ones |
| `GET /coverage?type=<type>` | List the resources of one coverage type, with the application and application service each maps to |
| `GET /coverage/{type}/{resource_id}` | Get one resource by type and ID |

```
Application / application service
        ^
        |  mapping
        |
Resource (one coverage type, for example github-repository)
```

### Application status

| Status | Meaning |
|---|---|
| `confirmed` | Reviewed and accepted |
| `proposed` | Waiting for review |
| `obsolete` | Retired |

### 6a. GET /applications

| Item | Detail |
|---|---|
| Query parameter | `confirmed_only` (optional). `true` returns confirmed applications only |
| Returns | A JSON array of applications |
| Fields | See 6d and 6e |

| Status | Meaning |
|---|---|
| 200 | Success |
| 401 | Missing token |

### 6b. GET /coverage

| Item | Detail |
|---|---|
| Query parameter | `type` (required). The coverage type, for example `github-repository` |
| Returns | A JSON array of resources, or `null` if the data could not be loaded |
| Fields | See 6f |
| Valid types | **TO CONFIRM** (full list) |

| Status | Meaning |
|---|---|
| 200 | Success |
| 400 | `type` is missing |
| 401 | Missing token |

### 6c. GET /coverage/{type}/{resource_id}

| Item | Detail |
|---|---|
| Path parameters | `type` and `resource_id`. The ID must be URL-encoded |
| Returns | One resource |

| Status | Meaning |
|---|---|
| 200 | Success |
| 401 | Missing token, or the token does not identify a user |
| 403 | No permission to read coverage |
| 404 | No resource with this type and ID |

### 6d. Application fields (from GET /applications)

| Field | Type | Always present | Meaning |
|---|---|---|---|
| `id` | string | yes | Unique application ID. Up to 32 characters: lowercase letters, digits, `-` and `_` |
| `name` | string | yes | Application name |
| `status` | string | yes | `confirmed`, `proposed`, or `obsolete` |
| `owner` | string | yes | Email group that owns the application. Use it to look up more, such as the L4 project owner |
| `sbu` | string | no | Legacy org hierarchy. Prefer `org_hierarchy` |
| `org_hierarchy` | array of strings | no | Current org hierarchy, L2 to L3 to L4 |
| `description` | string | no | Description |
| `category` | string | no | FinOps category |
| `subcategory` | string | no | FinOps subcategory |
| `fis_id` | string | no | FIS ID |
| `notes` | string | no | Free-text notes |
| `applicationServices` | array of ApplicationService | yes | The application's services. There can be several |

### 6e. ApplicationService fields (nested inside each application)

| Field | Type | Always present | Meaning |
|---|---|---|---|
| `id` | string | yes | Application service ID, formatted `<application_id>.<service_id>`. Up to 63 characters |
| `name` | string | yes | Application service name |
| `description` | string | no | Description |
| `primaryRepo` | string | no | Main GitHub repo of the application service |
| `owner` | string | no | Owner of the service. Defaults to the application owner, but can differ when several teams work on one application |

**Nested** means the services sit inside their application's record, not in a separate list:

```
Application  (id, name, status, owner, ...)
   └── applicationServices [
          ApplicationService  (id, name, primaryRepo, owner)
          ApplicationService  (id, name, primaryRepo, owner)
       ]
```

For a dataset, this is split into two tables: one row per application, and one row per application service carrying its application's `id`.

### 6f. CoverageResource fields (from GET /coverage)

| Field | Type | Always present | Meaning |
|---|---|---|---|
| `resource_id` | string | yes | Resource ID. The format differs by coverage type |
| `sbu` | string | no | Legacy org hierarchy. Prefer `org_hierarchy` |
| `department` | string | no | Legacy org hierarchy. Prefer `org_hierarchy` |
| `lifecycle` | string | yes | For example `production`, `archived`, or `unknown` |
| `backstage_entity_ref` | string or null | yes | Set when the resource is linked to a catalog entry |
| `is_confirmed_mapping` | true/false | yes | `true` when the mapping is confirmed |
| `application` | string or null | yes | Application ID |
| `application_service` | string or null | yes | Application service ID, formatted `<application_id>.<service_id>` |
| `proposed_mapping` | object | yes | AI-suggested mapping. **Do not use in workflows** |
| `org_hierarchy` | array of strings | no | Current org hierarchy, L2 to L3 to L4 |

### Rules for using the mapping

- **Trust `application` and `application_service` only when `is_confirmed_mapping` is `true`.** That is when they hold the accepted values.
- **Never read `proposed_mapping`.** It is an AI suggestion, and the documentation says not to use it.
- **`null`** in `application` or `application_service` means the resource is not mapped. Unmapped resources are worth counting.
- What `application` and `application_service` hold when `is_confirmed_mapping` is `false`: **TO CONFIRM**.

### Things that affect completeness

- **`null` is not "zero resources".** It means the data could not be loaded. A script must treat `null` as a failed pull and retry, never as an empty result.
- **Private resources are left out** of the `/coverage` list.
- **Resources without a `resource_id` are never returned.**
- **`/applications` includes proposed and obsolete entries** unless you filter. Keep the status column so they can be separated.

So a `/coverage` list is not guaranteed to be the full population of that resource type.

### How to read it

- **Bearer token**: the API key, sent in a header named `Authorization` with the word `Bearer` in front.
- **URL-encoded**: special characters in the ID are replaced so they are safe in a URL. A `/` becomes `%2F`.
- **401 vs 403**: 401 means the API does not know who you are. 403 means it knows, and you are not allowed.

### PowerShell

```powershell
$cov = "https://<coverage api host>"
$h = @{ Authorization = "Bearer $env:COVERAGE_API_KEY" }

# Applications and application services
$apps = Invoke-RestMethod "$cov/applications" -Headers $h

# Repo-to-application mapping
$repos = Invoke-RestMethod "$cov/coverage?type=github-repository" -Headers $h
if ($null -eq $repos) { throw "Coverage data not loaded. Retry later." }

# One resource (ID must be URL-encoded)
$id = [uri]::EscapeDataString('<resource_id>')
Invoke-RestMethod "$cov/coverage/github-repository/$id" -Headers $h
```

## 7. Data model

How the firm defines the pieces, from the data model documentation. This is the intended structure. Which parts the APIs actually return is tracked in section 8.

```
Application                          manually curated grouping, has an owner
  └── Application Service            can depend on other application services
        ├── Service Component        git repo, release pipeline, API registry
        │       │                    can depend on other components
        │       └── produces
        │             v
        ├── Versioned Artifact       software package, container image
        │
        └── Service Instance         one per environment or region
              │                      can depend on other service instances
              └── Deployment Resource    site.io app, on-prem VM, EC2 instance
                                         can be made of other deployment resources
```

| Piece | Plain meaning | Examples | Sits inside |
|---|---|---|---|
| Application | A manually curated group of application services that together deliver a business function or product. Has an owner | | |
| Application service | A defined part of an application. Made of one or more service components, deployed as possibly many service instances | | Application |
| Service component | A part of an application service that is independent of any release or deployment | Git repo, release pipeline, API registry | Application service |
| Versioned artifact | A snapshot of a service component, released with a version number or tag | Software package, container image | Application service |
| Service instance | A deployed instance of an application service. A grouping of deployment resources for one environment or region | | Application service |
| Deployment resource | Something used to run an application service within a service instance | site.io app, on-prem VM, EC2 instance | Service instance |

### The two flows that create these pieces

**Product management flow** (how an application comes to exist):

```
Business capability ──► Product ──► Application
        product definition     project execution
        (Salesforce, etc.)
```

**CI/CD flow** (how code becomes something running):

```
Service component ──► Versioned artifact ──► Service instance
        continuous integration     (continuous) deployment
```

| Step | Plain meaning |
|---|---|
| Product definition | A business capability is defined as a product. Recorded in tools such as Salesforce |
| Project execution | A product is delivered as one or more applications |
| Continuous integration (CI) | Code in a service component is built and tested into a versioned artifact |
| Continuous deployment (CD) | A versioned artifact is released to run as a service instance |

What this means for the dataset:

- **Upward link:** an application traces back to a product and a business capability. That link is made outside Backstage (product definition tools), so it is a separate dataset to join, not something to expect from these APIs.
- **Downward link:** repo (service component) to artifact to running instance is one chain. It ties what is in source control to what is deployed.

### Where dependencies exist in the model

| Level | Depends on | Crosses applications |
|---|---|---|
| Application service | Other application services | Yes |
| Service component | Other service components | Not stated |
| Service instance | Other service instances, which may belong to other application services and applications | Yes |
| Deployment resource | Can consist of other deployment resources (containment, not dependency) | Not stated |

Cross-team dependencies can therefore be read at two levels: application service to application service, and service instance to service instance.

### Notes

- **Region rule:** deployments of one application service in different data centers or regions are separate service instances, unless the service presents a synchronized global view.
- **On-prem vs cloud** is a property of the deployment resource type (on-prem VM vs EC2 instance), so it is derived from the resources under an application service, not stored on the application.
- **Deployment resources can overlap:** one deployment resource can be part of more than one other ("possibly non-exclusively"), so counts by parent may double count.

### To confirm

1. Which Backstage kind each piece uses. Known: application = Domain, application service = System. Service component is likely Component and deployment resource likely Resource. Versioned artifact and service instance: unknown.
2. Whether the APIs record which versioned artifact a service instance is running. The CI/CD flow says an artifact is deployed to become a service instance.
3. Whether coverage types line up with service component types and deployment resource types (for example `github-repository` = a service component).
4. Whether Backstage holds the product or business capability for an application, or whether that link exists only in the product definition tools.

## 8. What we can get, across both APIs

```
Application ──────────< ApplicationService ──────────< CoverageResource
 (id)                    (id = <app id>.<service id>)    (resource_id, one list per type)
   |                        |                               |
   owner (email group)      primaryRepo, owner              application, application_service
```

| Need | Available | Where from |
|---|---|---|
| Application ID, name, status | Yes | Coverage API `/applications` |
| Application service ID, name | Yes | Coverage API `/applications` (nested) |
| Service to application link | Yes | Nesting, and the service ID starts with the application ID |
| Owner | Yes, as an email group | `owner` on application and service |
| Org hierarchy (L2 to L4) | Yes, where filled | `org_hierarchy` |
| Main repo per service | Yes, where filled | `primaryRepo` |
| All repos mapped to a service | Yes, confirmed mappings only | `/coverage?type=github-repository` |
| Hosting and assets | Likely, one coverage type each | `/coverage?type=...` **TO CONFIRM** types |
| Resource lifecycle | Yes | `lifecycle` on each resource |
| Team members | No | Only the owner group is given. Members need a lookup elsewhere |
| Dependencies between services | Not yet | Defined in the data model (section 7) for application services and service instances. Not returned by either API seen so far |
| Service instances, versioned artifacts | Not yet | Defined in the data model. Not returned by either API seen so far |
| BCP tier, SOX flag, data sensitivity | No | Not in either API so far |
| Application lifecycle | Partly | `status` (confirmed, proposed, retired). No production/deprecated field |

## 9. Metrics and insights the data can support

A running list. Not mapped to risk drivers or scores. "Ready" means the fields are confirmed in the documentation. "Blocked" names what is missing.

### Inventory

| Metric or insight | Built from | Status |
|---|---|---|
| Number of applications, by status (confirmed, proposed, obsolete) | `/applications`: `status` | Ready |
| Number of application services per application | `/applications`: `applicationServices` | Ready |
| Applications and services per team | `/applications`: `org_hierarchy` | Ready |
| Share of applications not yet reviewed (proposed) | `/applications`: `status` | Ready |
| Applications in one API but not the other | `/applications` `id` vs catalog `metadata.name` | Blocked: confirm the IDs match |

### Ownership

| Metric or insight | Built from | Status |
|---|---|---|
| Applications and services with no owner recorded | Catalog `spec.owner` (optional field) | Ready |
| Owner type: AD group vs GitHub team | Catalog `spec.owner` prefix | Ready |
| Applications worked on by more than one team | Service `owner` differs from application `owner` | Ready |
| Services with no parent application recorded | Catalog `spec.domain` (optional field) | Ready |
| Applications with no org hierarchy | `org_hierarchy` missing | Ready |

### Code

| Metric or insight | Built from | Status |
|---|---|---|
| Services with no main repo | `primaryRepo` missing | Ready |
| Number of repos per service and per team | `/coverage?type=github-repository` | Ready |
| Repos mapped to a service that are not its main repo | Coverage repos vs `primaryRepo` | Ready |
| Repos with no confirmed application mapping | `is_confirmed_mapping` false, or `application` null | Ready |

### Hosting and infrastructure

| Metric or insight | Built from | Status |
|---|---|---|
| Resource counts by type, per service and per team | `/coverage` per type | Blocked: coverage type names |
| On-prem vs cloud mix per service and per team | Resource counts by type | Blocked: coverage type names |
| Number of distinct hosting types per service or team | Distinct coverage types | Blocked: coverage type names |
| Services with no deployment resources mapped | Services absent from every hosting type | Blocked: coverage type names |

### Mapping quality

| Metric or insight | Built from | Status |
|---|---|---|
| Share of resources with a confirmed mapping, per type | `is_confirmed_mapping` | Ready |
| Unmapped resources, per type | `application` null | Ready |
| Resources with no catalog entry | `backstage_entity_ref` null | Ready |
| Resources mapped to an obsolete application | Coverage `application` joined to `status` | Ready |

### Lifecycle

| Metric or insight | Built from | Status |
|---|---|---|
| Resources by lifecycle (production, archived, unknown) | Coverage `lifecycle` | Ready |
| Share of resources with lifecycle unknown | Coverage `lifecycle` | Ready |
| Production resources under an obsolete application | `lifecycle` joined to `status` | Ready |

### Trends (need two or more monthly snapshots)

| Metric or insight | Built from | Status |
|---|---|---|
| Applications and services added or retired, month over month | Snapshot comparison | Ready after month 2 |
| Change in mapping coverage, month over month | Snapshot comparison | Ready after month 2 |
| Ownership changes | Snapshot comparison of `owner` | Ready after month 2 |
| Growth or shrinkage in resources per team | Snapshot comparison | Ready after month 2 |

### Limits to keep in mind

- The coverage list leaves out private resources and resources with no ID, so mapping coverage will read higher than reality.
- Optional fields are omitted when empty. "Missing" can mean not recorded, not that it does not apply.
- `proposed_mapping` is never used.

### Not possible with these two APIs

- Dependencies between application services or service instances
- Multi-region deployment
- Team members
- BCP tier, SOX in-scope flag, data sensitivity
- Link from an application to its product or business capability

## 10. Still to confirm

1. Full list of coverage types, and the `resource_id` format for each.
2. Whether the coverage API's application and service IDs match `metadata.name` in the catalog export. This is the join between the two APIs.
3. What the mapping fields hold when `is_confirmed_mapping` is `false`.
4. Catalog export filter syntax.
5. Which API or endpoint returns dependencies (application service and service instance level), service instances, and versioned artifacts. The data model defines them. Neither API seen so far returns them.
6. Where BCP tier, SOX in-scope flag, and data sensitivity are recorded.
