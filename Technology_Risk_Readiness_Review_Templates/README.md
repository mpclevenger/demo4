# Technology Risk Readiness Reviews

Use these templates for material technology control design and readiness reviews. Tailor the depth of the review to the risks and intended use of the technology. Do not create separate RCMs or action trackers that require ongoing maintenance outside the central register.

## Workflow

| Stage | Activity | Output |
|---|---|---|
| 1. Intake and preliminary discovery | Record the technology and review status in Technology Reviews. Understand architecture, intended use, ownership, dependencies and operating model. Identify relevant risks and proposed control requirements. | Discovery notes using `06_Technology_Discovery_Guide.md`, proposed controls and architecture diagram where useful. |
| 2. Kickoff | Share the proposed scope and controls with the technology owner and coordinate working sessions. | `02_Readiness_Review_Kickoff_Memo.md`, generated RCM and links to relevant playbooks. |
| 3. Control walkthroughs | Confirm applicability and coverage; understand existing or proposed design, implementation, ownership and evidence. Apply `07_Technology_Risk_Assessment_Methodology.md`. Leverage existing firmwide controls where appropriate. | `03_Control_Walkthrough_Notes.md` where needed; update central register with conclusions and evidence references. |
| 4. Conclusions | Peer review material recommendations and conclusions; communicate the outcome of the review and agreed actions. | `04_Readiness_Review_Conclusions_Memo.md` and updated management RCM. |
| 5. Oversight | Follow agreed actions using existing issue and exception processes. Reassess as warranted by material changes or outstanding commitments. | Current control register and assessment history. |

`01_Operating_Model_Proposal_Email.md` is for initial leadership alignment. `05_Review_Completion_Checklist.md` is an optional internal checklist, not an additional management deliverable.

## How to use the central register

- Track the review in **Technology Reviews**. Select relevant IDs from the **Control Catalog** in the **Control Register**. Use one row per technology and control unless ownership or implementation differs. Leave Instance blank for 01 and use 2, 3 and so on for additional records. Keep each instance unique and unchanged. Additional Details Supplement appends to the baseline. Use overrides only when needed and record the reason.
- Select the technology in **Management RCM**. Copy the indicated range into a blank workbook using Paste Special for values and formats. Save as .xlsx. Confirm that the record count matches, text wraps and no formulas, internal tabs or workbook links remain. Date and version the copy before issuance.
- Record owners, conclusions, implementation status, supporting references, next actions and target dates in the Control Register. Clear completed actions and dates after retaining the closure evidence.
- Update Technology Reviews after each review. Retain prior conclusions and issued RCM versions with the review evidence.
- Keep the hosted playbook library URL current in the register. The playbooks provide guidance; approved firm requirements and procedures govern execution.

## Review boundaries

An adequate design does not establish implementation or ongoing operating effectiveness. A proposed control is not a finding, and a lack of evidence is not automatically an implementation failure. Record the limitation and the appropriate follow-up. Refer matters within Cybersecurity or other specialist functions to those teams. Use established approval, issue management and risk acceptance processes rather than introducing parallel gates.

## File references

The separately maintained `Technology_Risk_Control_Catalog3.ods` is the authoritative working register. This document package intentionally does not contain a second copy of that workbook. Insert current site, register, RCM and evidence links where indicated before distributing a template.
