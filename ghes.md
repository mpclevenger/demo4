# Data contract: GitHub Enterprise Server (GHES)

## Contract summary

| | |
|---|---|
| Provider | Our own pull script, run from a laptop (temporary until a strategic source exists) |
| Delivery | Four CSVs per run: repos, repo languages, recent commits, dependencies; plus an error log |
| Access | Enterprise read-only token in GHES_TOKEN; no admin, so branch protection is not available |
| Scope | Every repo in every org the token can see; no filtering in the pull |
| Grain | Repo; repo + language; repo + commit (last 50 on the default branch); repo + package + version |
| Keys | full_name |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### No sample provided yet. These are the GitHub API fields the pull requests.

| Column | As described | Kept |
|---|---|---|
| full_name | repo list | Yes |
| owner.login | repo list | Yes |
| visibility | repo list | Yes |
| archived | repo list | Yes |
| fork | repo list | Yes |
| default_branch | repo list | Yes |
| created_at | repo list | Yes |
| pushed_at | repo list | Yes |
| size | repo list | Yes |
| language name and bytes | languages call | Yes |
| sha | commits call (last 50) | Yes |
| author.login | commits call | Yes |
| commit.author.email | commits call | Yes |
| commit.author.date | commits call | Yes |
| committer.login | commits call | Yes |
| parents | commits call | Yes |
| commit.message | commits call; read for AI markers, never stored | No |
| packages[].name | dependency SBOM call | Yes |
| packages[].versionInfo | dependency SBOM call | Yes |
| packages[].externalRefs (purl) | dependency SBOM call | Yes |

## Cleansing rules

- Write values as returned; flags (archived, fork) are columns, not filters.
- Commit messages are read in memory only; just the names of matched AI tools are written (ai_markers).
- ecosystem is taken from the start of each package's purl.
- Repos with no SBOM, or failed calls, go to the error log rather than being dropped silently.

## How we use it

- Repo owner = most frequent author of the last 50 commits (bots excluded), matched to PERSON by email, rolled up to the L4 leader.
- Languages and dependencies are checked against reference lists (legacy languages, agent frameworks).
- GitHub-type action items link to repos through the repo name in their link.

## Metrics and risk drivers

| Scoring item | Assessed with | Metric | Risk drivers | Data rule |
|---|---|---|---|---|
| uses_agent_frameworks | data | team has >= 1 repo with a dependency on the agent framework list (GHES dependencies) | RD07 Agent development | RD07: value == True |
| commit_author_pct | data | team members who authored >= 1 commit / headcount (GHES commits, last 50 per repo; a lower bound) | RD10 Team members capable of scripting | RD10: TBD |
| legacy_language_pct | data | legacy-language bytes / all language bytes across the team's repos (GHES languages + legacy language list) | RD21 Legacy languages in codebase | RD21: value >= 30 |
| contributing_teams | data | distinct teams of commit authors on the team's repos (GHES commits -> PERSON -> team) | RD25 Multiple teams contribute to deliverables | RD25: value > 1 |
| ai_marked_commit_pct | data | commits by team members with an AI marker / commits by team members (GHES commits, last 50 per repo) | RD39 AI tool use in day-to-day work | RD39: TBD |

hosting_architecture_diversity (RD11) could also use GHES languages as a data option; it is assessed with the question today.

## Quality checks (every load)

- Repo count per org vs. last month.
- Count of repos in the error log.
- Count of commit author emails with no match in Workday.

## Known limitations

- Branch protection cannot be read without admin.
- Only the last 50 commits per repo are pulled, so commit-based measures are a lower bound.
- AI markers show AI use where a tool leaves a trace; no marker does not prove no AI use.

## Open questions

- Include personal repos outside any org?
- Is the dependency graph turned on for the server (needed for the SBOM call)?
- Who maintains the legacy language and agent framework lists?
