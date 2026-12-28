# Clinical Data Hub — LMV Bio Tech

A single-file electronic data capture (EDC) tool for the prospective cohort study
*"Prognostic Value of the Admission Platelet-to-Lymphocyte Ratio for Predicting
In-Hospital Complications in Patients with Acute Coronary Syndrome."*

Digitizes the study's Clinical Proforma / Case Record Form (Annexure C) for use by
three researchers (Lokesh Sharma — Administrator; Vishal Vasita and Megh Patel —
Researchers).

## Local edition

This is the PIN-based browser version. Keep it separate from the shared Supabase application. The code and Git bundle contain no patient database.

Before replacing a local copy, download a JSON backup in the old app under Settings & Backup. Store it securely. Use the same browser profile and site address, including protocol and port. Opening a downloaded HTML file under a different path may show separate storage. If the registry looks empty, return to the original address and check the profile before adding participants. To move records, review the merge prompt under Backup & restore. The newer modification time wins for a matching internal ID. Check the resulting count and study IDs.

## Using the redesigned workspace

- Overview shows all saved records and drafts separately from enrolment. Completed legacy records count toward enrolment. Legacy drafts remain in Participants. The default target of 200 is editable by the administrator.
- Participants supports search, filtering, sorting, pagination and an expanded clinical table. New registrations can be saved as drafts. The registration checklist follows the visual example. Confirm age and timing requirements against the approved protocol before use.
- All eight original form sections remain accessible. Editing clinical fields returns a completed record to draft and clears verification. After review, complete the record again before verification.
- Use the participant selector in Lab results, Risk scores or Outcomes. Enter absolute CBC counts per microlitre, as in the original file. SYNTAX is recorded under PCI.
- Data queries are local. Replies do not send messages. The audit view reads local history and is not tamper-proof. Older entries may lack field-level details.
- Reports include drafts by default. Select Enrolled, Complete or Verified to narrow the cohort. Use Print / PDF to save a report via the browser. Planned statistical analyses are placeholders.
- Excel export requires the ExcelJS script to load from the CDN. JSON is the complete record backup, including query history. Avoid editing in multiple tabs.

## What it does

- 8-step guided CRF entry matching the paper form section by section, with
  autosave, drafts, and a review step.
- Automatic PLR, NLR and SIRI calculation from admission CBC values (never
  overwrites raw lab values; flags likely unit mix-ups and missing inputs).
- TIMI (UA/NSTEMI and STEMI models) and HEART score calculators built from the
  protocol's validated point systems (Annexure D).
- GRACE 2.0: value entered from the official calculator, with risk-category
  suggestion from the published cut-offs (≤108 Low / 109–140 Intermediate / >140
  High) — not a fabricated additive formula, since GRACE uses a non-linear
  nomogram.
- Automatic primary composite outcome (ischemia, acute HF, cardiogenic shock,
  sustained VT/VF, stroke/TIA, in-hospital death), never defaulting a missing
  component to "No."
- Patient list with search/filter/sort, a live dashboard, a team-activity view,
  and Excel (.xlsx, with live formulas + data dictionary) / CSV / JSON backup
  export.
- PIN-gated accounts for the three users (a local convenience, **not** real
  authentication).

## Current limitations

- **No shared backend yet.** Data is stored in `localStorage` on each device, so
  the three researchers do not currently see each other's entries. Use the JSON
  backup/restore to move data between devices in the meantime.
- No offline sync, Excel import, or PWA install — see the original project
  brief for the full roadmap.
- Do not enter real patient data until your institution has approved hosting,
  privacy and backup arrangements; this build is not currently HIPAA/DPDP-grade
  secure storage.

## Running it

Open index.html in a modern browser for local testing. No build step is required. To recreate the repository from the Git bundle, run the following command in the folder containing the bundle.

```sh
git clone clinical-data-hub.bundle clinical-data-hub
```

## License

Internal research tool for Faculty of Pharmacy, Swaminarayan University. Add a
license of your choice before any public distribution.
