# Backstage data: metrics and insights list

A running list of what can be calculated from the two APIs. Field and call details are in `backstage-api-cheatsheet.md`.

## Inventory

| Metric or insight | Built from |
|---|---|
| Number of applications, by status (confirmed, proposed, obsolete) | `/applications`: `status` |
| Number of application services per application | `/applications`: `applicationServices` |
| Applications and services per team | `/applications`: `org_hierarchy` |
| Share of applications not yet reviewed (proposed) | `/applications`: `status` |
| Applications in one API but not the other | `/applications` `id` vs catalog `metadata.name` |

## Ownership

| Metric or insight | Built from |
|---|---|
| Applications and services with no owner recorded | Catalog `spec.owner` |
| Owner type: AD group vs GitHub team | Catalog `spec.owner` prefix |
| Applications worked on by more than one team | Service `owner` differs from application `owner` |
| Services with no parent application recorded | Catalog `spec.domain` |
| Applications with no org hierarchy | `org_hierarchy` missing |

## Code

| Metric or insight | Built from |
|---|---|
| Services with no main repo | `primaryRepo` missing |
| Number of repos per service and per team | `/coverage?type=github-repository` |
| Repos mapped to a service that are not its main repo | Coverage repos vs `primaryRepo` |
| Repos with no confirmed application mapping | `is_confirmed_mapping` false, or `application` null |

## Hosting and infrastructure (needs the other coverage type names)

| Metric or insight | Built from |
|---|---|
| Resource counts by type, per service and per team | `/coverage` per type |
| On-prem vs cloud mix per service and per team | Resource counts by type |
| Number of distinct hosting types per service or team | Distinct coverage types |
| Services with no deployment resources mapped | Services absent from every hosting type |

## Mapping quality

| Metric or insight | Built from |
|---|---|
| Share of resources with a confirmed mapping, per type | `is_confirmed_mapping` |
| Unmapped resources, per type | `application` null |
| Resources with no catalog entry | `backstage_entity_ref` null |
| Resources mapped to an obsolete application | Coverage `application` joined to `status` |

## Lifecycle

| Metric or insight | Built from |
|---|---|
| Resources by lifecycle (production, archived, unknown) | Coverage `lifecycle` |
| Share of resources with lifecycle unknown | Coverage `lifecycle` |
| Production resources under an obsolete application | `lifecycle` joined to `status` |

## Trends (need two or more monthly snapshots)

| Metric or insight | Built from |
|---|---|
| Applications and services added or retired, month over month | Snapshot comparison |
| Change in mapping coverage, month over month | Snapshot comparison |
| Ownership changes | Snapshot comparison of `owner` |
| Growth or shrinkage in resources per team | Snapshot comparison |
