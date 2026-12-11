"""
GHES monthly pull for the risk assessment (temporary, until a strategic source exists).

Writes four CSVs and an error log to OUTPUT_DIR:
  ghes_repos_YYYYMM.csv          one row per repo
  ghes_repo_languages_YYYYMM.csv one row per repo + language
  ghes_repo_commits_YYYYMM.csv   one row per repo + commit (last COMMITS_PER_REPO on the default branch)
  ghes_repo_dependencies_YYYYMM.csv one row per repo + package + version
  ghes_errors_YYYYMM.log         one line per failed call

Rules:
  - Pull everything the token can see. No filtering; archived and fork are columns, not filters.
  - Commit messages are read in memory only. Only the names of matched AI tools are written.
  - Anything that fails is written to the error log, never dropped silently.

Needs: Python 3.8+ (standard library only, nothing to install).
Token: set the GHES_TOKEN environment variable first (read-only token is enough).
  PowerShell:  $env:GHES_TOKEN = "your-token"
  bash/zsh:    export GHES_TOKEN="your-token"
Run:   python ghes_pull.py
"""

import csv
import json
import os
import re
import ssl
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timezone

# ---------------------------------------------------------------------------
# Settings - change these, not the code below
# ---------------------------------------------------------------------------
GHES_API = "https://YOUR-GHES-HOST/api/v3"   # your server's API address
OUTPUT_DIR = "ghes_output"                   # folder for the CSVs and the log
SNAPSHOT_MONTH = ""                          # e.g. "202612"; blank = current month
COMMITS_PER_REPO = 50                        # most recent commits on the default branch (max 100)
INCLUDE_PERSONAL_REPOS = False               # True = also pull repos owned by individual users (slow)
CA_FILE = ""                                 # path to your company CA bundle, if HTTPS errors mention certificates
TIMEOUT_SECONDS = 60

# AI tools to look for. A commit matches a tool if any of its patterns is found in the
# commit message, or the tool name appears in a bot author or committer login (e.g. copilot-swe-agent[bot]).
# Only bot logins are checked, so a person called Devin or Cody is not counted.
# Add or remove tools here. Patterns are case-insensitive regular expressions.
AI_MARKERS = {
    "Claude":    [r"co-authored-by:.*claude", r"generated (with|by) \[?claude"],
    "Copilot":   [r"co-authored-by:.*copilot", r"generated (with|by) .*copilot"],
    "Cursor":    [r"co-authored-by:.*cursor", r"generated (with|by) cursor"],
    "Windsurf":  [r"co-authored-by:.*windsurf"],
    "Codeium":   [r"co-authored-by:.*codeium"],
    "Tabnine":   [r"co-authored-by:.*tabnine"],
    "Aider":     [r"co-authored-by:.*aider", r"^aider: "],
    "Devin":     [r"co-authored-by:.*devin"],
    "Gemini":    [r"co-authored-by:.*gemini", r"generated (with|by) gemini"],
    "ChatGPT":   [r"co-authored-by:.*(chatgpt|openai|codex)", r"generated (with|by) (chatgpt|openai|codex)"],
    "Amazon Q":  [r"co-authored-by:.*(amazon q|codewhisperer)"],
    "Cody":      [r"co-authored-by:.*(cody|sourcegraph)"],
}
# ---------------------------------------------------------------------------

LOGIN_HINTS = {name: re.sub(r"\s+", "", name).lower() for name in AI_MARKERS}
COMPILED = {name: [re.compile(p, re.IGNORECASE | re.MULTILINE) for p in pats] for name, pats in AI_MARKERS.items()}


def token():
    t = os.environ.get("GHES_TOKEN", "").strip()
    if not t:
        sys.exit("GHES_TOKEN is not set. See the top of this file for how to set it.")
    for prefix in ("Bearer ", "bearer ", "token "):
        if t.startswith(prefix):
            t = t[len(prefix):]
    return t


TOKEN = token()
CTX = ssl.create_default_context(cafile=CA_FILE) if CA_FILE else ssl.create_default_context()
errors = []


def log_error(repo, what, detail):
    errors.append(f"{datetime.now(timezone.utc).isoformat(timespec='seconds')}\t{repo}\t{what}\t{detail}")


def request(url):
    """GET a URL. Returns (data, next_page_url). Waits on rate limits and retries server errors."""
    for attempt in range(5):
        req = urllib.request.Request(url, headers={
            "Authorization": f"Bearer {TOKEN}",
            "Accept": "application/vnd.github+json",
            "User-Agent": "risk-assessment-ghes-pull",
        })
        try:
            with urllib.request.urlopen(req, timeout=TIMEOUT_SECONDS, context=CTX) as resp:
                body = resp.read().decode("utf-8")
                links = resp.headers.get("Link", "")
                m = re.search(r'<([^>]+)>;\s*rel="next"', links)
                return (json.loads(body) if body else None), (m.group(1) if m else None)
        except urllib.error.HTTPError as e:
            remaining = e.headers.get("X-RateLimit-Remaining")
            if e.code in (403, 429) and (remaining == "0" or e.headers.get("Retry-After")):
                wait = int(e.headers.get("Retry-After") or 0)
                if not wait:
                    reset = int(e.headers.get("X-RateLimit-Reset", time.time() + 60))
                    wait = max(reset - int(time.time()), 5)
                print(f"  rate limited, waiting {wait}s ...")
                time.sleep(wait)
                continue
            if e.code >= 500 and attempt < 4:
                time.sleep(5 * (attempt + 1))
                continue
            raise
        except urllib.error.URLError:
            if attempt < 4:
                time.sleep(5 * (attempt + 1))
                continue
            raise
    raise RuntimeError(f"gave up after retries: {url}")


def get_all(url):
    """Follow page links and return every item."""
    items = []
    while url:
        data, url = request(url)
        items.extend(data or [])
    return items


def api(path, **params):
    q = urllib.parse.urlencode(params)
    return f"{GHES_API.rstrip('/')}{path}" + (f"?{q}" if q else "")


def ai_markers(message, *logins):
    found = []
    logins = " ".join(l.lower() for l in logins if l and ("[bot]" in l.lower() or l.lower().endswith("bot")))
    for name, pats in COMPILED.items():
        if any(p.search(message or "") for p in pats) or (LOGIN_HINTS[name] in logins):
            found.append(name)
    return ";".join(found)


def purl_ecosystem(purl):
    m = re.match(r"pkg:([^/]+)/", purl or "")
    return m.group(1) if m else ""


def main():
    month = SNAPSHOT_MONTH or datetime.now().strftime("%Y%m")
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    path = lambda name: os.path.join(OUTPUT_DIR, f"{name}_{month}.csv")

    files = {
        "repos": (path("ghes_repos"), ["full_name", "org", "visibility", "archived", "fork", "default_branch",
                                       "created_at", "pushed_at", "size_kb"]),
        "languages": (path("ghes_repo_languages"), ["full_name", "language", "bytes"]),
        "commits": (path("ghes_repo_commits"), ["full_name", "sha", "author_login", "author_email", "author_date",
                                                "committer_login", "is_merge", "ai_markers"]),
        "deps": (path("ghes_repo_dependencies"), ["full_name", "package_name", "version", "ecosystem", "purl"]),
    }
    handles = {k: open(p, "w", newline="", encoding="utf-8-sig") for k, (p, _) in files.items()}
    writers = {k: csv.writer(handles[k]) for k in files}
    for k, (_, header) in files.items():
        writers[k].writerow(header)

    # 1. owners to scan: every org, plus users if asked
    owners = [("org", o["login"]) for o in get_all(api("/organizations", per_page=100))]
    if INCLUDE_PERSONAL_REPOS:
        owners += [("user", u["login"]) for u in get_all(api("/users", per_page=100)) if u.get("type") == "User"]
    print(f"{len(owners)} owners to scan")

    counts = {k: 0 for k in files}
    for kind, owner in owners:
        try:
            repos = get_all(api(f"/orgs/{owner}/repos", type="all", per_page=100) if kind == "org"
                            else api(f"/users/{owner}/repos", type="owner", per_page=100))
        except Exception as e:
            log_error(owner, "list repos", e)
            continue
        print(f"{owner}: {len(repos)} repos")

        for r in repos:
            full = r["full_name"]
            writers["repos"].writerow([full, owner, r.get("visibility", ""), r.get("archived"), r.get("fork"),
                                       r.get("default_branch", ""), r.get("created_at", ""), r.get("pushed_at", ""),
                                       r.get("size", "")])
            counts["repos"] += 1

            # 2. languages (all of them, with bytes)
            try:
                langs, _ = request(api(f"/repos/{full}/languages"))
                for lang, b in (langs or {}).items():
                    writers["languages"].writerow([full, lang, b])
                    counts["languages"] += 1
            except Exception as e:
                log_error(full, "languages", e)

            # 3. last N commits on the default branch (messages are not stored)
            if r.get("default_branch"):
                try:
                    commits, _ = request(api(f"/repos/{full}/commits", sha=r["default_branch"],
                                             per_page=min(COMMITS_PER_REPO, 100)))
                    for c in commits or []:
                        author, committer, info = c.get("author") or {}, c.get("committer") or {}, c.get("commit") or {}
                        a_login, c_login = author.get("login", ""), committer.get("login", "")
                        writers["commits"].writerow([
                            full, c.get("sha", ""), a_login, (info.get("author") or {}).get("email", ""),
                            (info.get("author") or {}).get("date", ""), c_login, len(c.get("parents") or []) > 1,
                            ai_markers(info.get("message", ""), a_login, c_login)])
                        counts["commits"] += 1
                except urllib.error.HTTPError as e:
                    log_error(full, "commits", "empty repository" if e.code == 409 else e)
                except Exception as e:
                    log_error(full, "commits", e)

            # 4. dependencies from the dependency graph SBOM
            try:
                sbom, _ = request(api(f"/repos/{full}/dependency-graph/sbom"))
                for p in ((sbom or {}).get("sbom") or {}).get("packages", []):
                    purl = next((x.get("referenceLocator", "") for x in p.get("externalRefs", [])
                                 if x.get("referenceType") == "purl"), "")
                    writers["deps"].writerow([full, p.get("name", ""), p.get("versionInfo", ""),
                                              purl_ecosystem(purl), purl])
                    counts["deps"] += 1
            except urllib.error.HTTPError as e:
                log_error(full, "dependencies", "no SBOM (dependency graph off or empty repo)" if e.code == 404 else e)
            except Exception as e:
                log_error(full, "dependencies", e)

    for h in handles.values():
        h.close()
    with open(os.path.join(OUTPUT_DIR, f"ghes_errors_{month}.log"), "w", encoding="utf-8") as f:
        f.write("time\trepo\tcall\terror\n" + "\n".join(errors) + ("\n" if errors else ""))

    print("\nDone.")
    for k, (p, _) in files.items():
        print(f"  {counts[k]:>8} rows  {p}")
    print(f"  {len(errors):>8} errors {os.path.join(OUTPUT_DIR, f'ghes_errors_{month}.log')}")


if __name__ == "__main__":
    main()
