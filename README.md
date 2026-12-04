# Clinical Data Hub — LMV Bio Tech

A single-file electronic data capture (EDC) tool for the prospective cohort study
*"Prognostic Value of the Admission Platelet-to-Lymphocyte Ratio for Predicting
In-Hospital Complications in Patients with Acute Coronary Syndrome."*

Digitizes the study's Clinical Proforma / Case Record Form (Annexure C) for use by
three researchers (Lokesh Sharma — Administrator; Vishal Vasita and Megh Patel —
Researchers).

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

This is a single self-contained HTML file (`index.html`) — no build step, no
server required for basic use.

- **Locally:** open `index.html` in a browser.
- **GitHub Pages:** enable Pages for this repo (Settings → Pages → deploy from
  `main` branch, root), then open the published URL.

## License

Internal research tool for Faculty of Pharmacy, Swaminarayan University. Add a
license of your choice before any public distribution.
