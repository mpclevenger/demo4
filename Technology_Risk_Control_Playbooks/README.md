# Technology Risk Control Playbooks

Extract the entire ZIP. Open `site/index.html` for the offline library. Use `docs/index.md` and `docs/crosswalk.md` to find the editable sources. The historical folder contains superseded references.

The library contains 44 control IDs across 43 control pages. AM-03 and AM-06 share a page. Confirm acceptance of combined certification with SOX and use the matching 44-entry workbook before issuance.

Before publication, add internal links for the Access Control Standard in AM-05 and Technology Change Control in CM-01. CM-02 references population-filtering-exclusion-rationale.md by filename pending its location.

## Build the site

Run these commands from this folder. The default build is for hosting. Use the last command to regenerate the offline copy.

```sh
python -m pip install -r requirements.txt
python -m mkdocs build --strict --site-dir hosted
python -m mkdocs build --strict -f offline.yml
```
