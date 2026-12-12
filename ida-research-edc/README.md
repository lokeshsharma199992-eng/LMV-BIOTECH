# IDA Research EDC

Responsive clinical research EDC preview for the prospective observational study of oral iron supplementation side effects among pregnant women with iron deficiency anemia.

## Run locally
Requires Node.js 20+.

```bash
npm install
npm run dev
```

Open the Vite URL printed in the terminal (usually http://localhost:5173).

## Preview safety
This branch contains a front-end preview with synthetic demo records only. It is not approved for real patient data or clinical deployment. The role selector is illustrative, not production authentication. No patient identifiers or credentials are included.

## Protocol-aware logic
- Target enrollment: 96 (pending PI reconciliation with finite-population calculation).
- OISEM-P: 7 symptom items scored 0–3; total 0–21; no invented severity cutoffs.
- Naranjo: protocol item scoring and standard causality bands.
- Hartwig & Siegel: levels 1, 2, 3, 4a, 4b, 5, 6, 7; Mild 1–2, Moderate 3–4b, Severe 5–7.
- MARS-5 wording/scoring and follow-up intervals remain pending PI confirmation.

Before real use, implement and independently verify backend authentication, role enforcement, PostgreSQL persistence, encryption, consent and identity separation, append-only audit trail, offline synchronization/conflict management, backups, and validated exports. Obtain institutional approvals.
## Browser preview
Open this Vite project in StackBlitz: https://stackblitz.com/github/lokeshsharma199992-eng/LMV-BIOTECH/tree/ida-research-edc/ida-research-edc?title=IDA%20Research%20EDC
