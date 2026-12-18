# Incident API Cheat Sheet

## How the three endpoints fit together

```
GET sbu list ──► pick an sbu name (optional filter)
                      │
                      ▼
GET all incidents ──► loop pageNumber until totalPages ──► collect each "id"
                      │
                      ▼
GET incident by id ──► full detail (action item status, eta, assignee, resolvedDate)
```

- **Every call:** REST GET with the header `X-API-KEY: <your key>`
- **Status codes:** 200 OK, 400 bad request (usually a missing or misformatted parameter), 401 bad or missing key, 500 server error

## 1. Get all incidents (paginated summary)

`{base}/api/public/incident/incidents?lastModifiedFromDate=...&lastModifiedToDate=...&pageNumber=...`

| Parameter | Required | Notes |
|---|---|---|
| `lastModifiedFromDate` | Yes | `yyyy-MM-dd` |
| `lastModifiedToDate` | Yes | `yyyy-MM-dd`, inclusive |
| `pageNumber` | Yes | Which page to return |
| `rowsperpage` | No | 1–1000, default 1000 |
| `onlyCriticalOrSweEscalated` | No | Default `false` (everything). `true` returns only incidents where Critical/SWE was raised on the RPD or defcon is above 0 |
| `sbu` | No | Default `all`. Otherwise pass the SBU `name` (from the SBU endpoint) |
| `incidentType` | No | Default `all`. Other values: `critical/swe`, `non-critical`, `error-budgets postmortem`, `maintenance activity` |

**Returns:** a `pagination` block (`currentPage`, `rowsPerPage`, `totalRows`, `totalPages`) and `items[]`.

Each item has: `id`, `title`, `originatingTickets[]` (`Id`), `sbu`, `status`, `startDateTime`, `endDateTime`, `incidentType`, `emergencyCurators[]`, `criticalOrSweEscalated`, `startedWithoutIncident`, `postmortemConducted`, `lastModifiedOn`, `incidentDefcon`, `incidentDefconType`, `author`, and `postmortems[]` (with `id`, `rpdId`, `primary`, and `actionItems[]` holding only `ticketOrJiraId` and `type`).

**Things to understand**

- **The date filter is on last modified date, not incident start date.** An old incident edited last week shows up, and an incident untouched since before your range does not.
- **One call returns one page.** Loop until you have fetched `totalPages`, then check that your row count equals `totalRows`.
- **Values with spaces, slashes or ampersands need URL encoding**, e.g. `error-budgets%20postmortem`, `critical%2Fswe`, and `%26` for `&` in an SBU name.

## 2. Get one incident (full detail)

`{base}/api/public/incident/byid?id={id}` with `id` (string, required).

**Returns everything above except `incidentType` and `author`, plus:**

- `contributingFactors[]`
- `users[]` (`role`, `username`)
- `meetingDate`
- `postmortemQA[]` (`questionId`, `question`, `answer`)
- `postmortemParticipants[]` (`email`, `type`)
- `timelineItems[]` (`id`, `title`, `timestamp`, `label`, `description`)
- `sir`

**Action items here carry the full detail:**

| Field | Notes |
|---|---|
| `ticketOrJiraId` | |
| `type` | `Ticket`, `Github`, or `Jira` |
| `title` | |
| `severity` | |
| `status` | |
| `eta` | Datetime stamp (due date) |
| `resolvedDate` | Empty while the item is open |
| `assignee` | First and last name |

Action item status, due date, resolved date and assignee only come from this endpoint, one incident per call.

## 3. Get SBUs

`{base}/api/public/sbu?isActive=true`

`isActive=true` returns active SBUs, `isActive=false` returns inactive ones.

**Returns:** an array of `id`, `name`, `emailGroup`.

## PowerShell example (pull all pages)

```powershell
$base    = "https://<host>"
$headers = @{ "X-API-KEY" = $env:INCIDENT_API_KEY }
$all = @(); $page = 1

do {
    $uri = "$base/api/public/incident/incidents?lastModifiedFromDate=2026-12-01&lastModifiedToDate=2026-12-18&pageNumber=$page&rowsperpage=1000"
    $r = Invoke-RestMethod -Uri $uri -Headers $headers
    $all += $r.items
    $page++
} while ($page -le $r.pagination.totalPages)

"Pulled $($all.Count) of $($r.pagination.totalRows)"
```

Untested. Assumes pages start at 1. If they start at 0 the first page is skipped without an error, so the last line is the completeness check.

## Confirm before relying on this

1. **First page number:** 0 or 1 is not stated.
2. **Date range:** whether there is a maximum range is not stated.
3. **Filter overlap:** `onlyCriticalOrSweEscalated=true` and `incidentType=critical/swe` look similar. The first also catches defcon above 0, but how they combine is not stated.
4. **Time zone** of `eta`, `resolvedDate` and the other timestamps is not stated.
5. **Last-modified behavior:** whether an incident's `lastModifiedOn` changes when one of its action items changes is not stated. If it does not, a pull by modified date will miss action item updates.