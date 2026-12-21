# Technology Risk Control Playbook Library

This release contains 43 current control entries across 42 Markdown playbook pages. AM-05 and AM-06 share one page; Cybersecurity entries are referrals, not Technology Risk assessments. The active crosswalk maps the completed catalog to the playbooks.

## Use the library

Open `site/index.html` for the included, refreshed offline HTML preview. The Markdown sources in `docs/` and the updated MkDocs configuration remain authoritative for editing and deployment.

## Edit and build with MkDocs

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
mkdocs serve
mkdocs build --strict
```

On Windows, activate with `.venv\Scripts\Activate.ps1`. The included offline preview is a lightweight static rendering of the current Markdown; it is not a MkDocs Material build. Rebuild with the pinned requirements for internal hosting. No site has been published.

The historical folder preserves prior source mapping and review as historical reference only. Use the active crosswalk and three-perspective review for current control IDs, paths and scope.
