# Work notes

## 2026-12-20 — Align playbooks and K8s register to the control catalog

Status: complete for the items below. The 35 short-form playbooks have not been rewritten.

### Workbook (Technology_Risk_Control_Catalog3.ods)

- Control Register, K8s: legacy K8S-16 remapped from CM-04 to CM-02 (now K8s-CM-02-01) and legacy K8S-15 from CM-03 to CM-04 (now K8s-CM-04-01). K8s has no CM-03 record; CM-03 applies to in-house developed applications only.
- Combined records split: review moved from AM-05 to AM-06, decommissioning from GOV-04 to GOV-05, incident handling from OP-03 to OP-06, recovery validation from BR-01 to BR-03. The four previously empty records now hold that text.
- All 31 description overrides rewritten in active voice. Content otherwise unchanged.
- Control Catalog, CM-03: application layer excluded with the reason stated; "compensating controls" replaced by approved, time-limited exemption.
- Formulas, validations and named ranges untouched; workbook recalculated with no errors.

### Docs

- CM-03 playbook replaced with the agreed version (application layer excluded, with rationale).
- Frequency labels on AM-01, AM-02, AM-04, AM-05, AM-06 and AM-08 set to the catalog values.
- Offline preview pages in `site/` refreshed for the six changed pages only.
- Checked: every playbook header (domain, frequency, oversight) and every crosswalk row matches the catalog; all links resolve.

### Open items

- K8s-AM-01-01 (administrative access and MFA) and K8s-BR-02-01 (availability and resilience design) do not match their catalog controls.
- Frequency overrides remain on SEC-01 and SEC-02; legacy record K8S-21 is absent; all owners are TBD.
- Catalog playbook references for OP-05, BR-04, DM-06 and GOV-03 are still blank.
- CM-02 (quarterly) and AM-06 (annual, Q2) frequencies to be confirmed against firm requirements.
- README still states the workbook is not modified.
