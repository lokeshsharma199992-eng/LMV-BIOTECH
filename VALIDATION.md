# LMV Biotech ACS–PLR EDC — v2.1 technical verification

Date: 1 January 2027. Scope: browser-based synthetic workflow and frontend regression, not clinical validation, production database certification or regulatory qualification.

## Test results

| Test | Expected / observed | Result |
|---|---|---|
| JS syntax | Node syntax check passed | PASS |
| Demo screening | 42 synthetic registry entries, 39 enrolled analytic records, 3 documented exclusions | PASS |
| Dashboard denominators and filters | Counts reconcile; sex / temporary PLR-band filters constrain cohort | PASS |
| Exploratory statistics | Descriptive, comparisons, correlation, ROC/AUC, logistic regression pages render without JS errors in synthetic test | PASS |
| ROC approval | Initially unset; synthetic approval of 200 recorded with reason, temporary 107–225 band unchanged | PASS |
| PLR range endpoints | 106 Low; 107 and 225 Normal; 226 High; missing result Missing | PASS |
| GRACE original in-hospital points fixture | 185 (sum of eight displayed component points; NOT official GRACE 2.0 probability) | PASS |
| TIMI STEMI all-positive fixture | 14 points; no inputs returns missing | PASS |
| TIMI UA/NSTEMI all-positive fixture | 7 points | PASS |
| HEART fixture | 9 points | PASS |
| SYNTAX explicitly no lesions | Zero if confirmed; otherwise blank | PASS |
| Workbook download | 17 worksheets; Dashboard last; 5 native Excel chart parts; editable, no sheet protection; three exclusions retained | PASS |
| Report PDF | Chromium generated a 5-page PDF with page-number footer | PASS |
| Patient timeline | Twelve stages, opens per record | PASS |
| Quality centre | Synthetic missing/inconsistent fields flagged | PASS |
| Demo recovery | Export, reset, restore; reject file marked live | PASS |
| Isolation | Network requests blocked in test; demo initialized without Supabase; localStorage unmodified | PASS |
| Responsive preview | Desktop and mobile screenshots rendered | PASS |

Previous v2 verification covered mocked live sign-in, workbook cached chart counts, verified-record correction/review workflow and custom numerical routines against SciPy reference fixtures. v2.1 retains the core score and statistical routines. Current tests ran in Chromium with synthetic data, Python/openpyxl workbook inspection and Node syntax check. No live data was sampled or changed as part of verification.

## Important study limitations

- Original GRACE points are explicitly distinguished from GRACE 2.0. Official GRACE 2.0 output is separately recorded; do not substitute an unvalidated approximation.
- TIMI subtype criteria follow their separate point models, HEART requires investigator history/ECG assessment, and SYNTAX requires complete angiographic lesion descriptors. Component fixture checks are not clinical validation; investigators must independently validate results including thresholds, actual lab assay-specific troponin upper reference limit and lesion weights before research use. The requested CRF reference ranges are study settings, not universal clinical thresholds.
- Temporary PLR ranges are descriptive, not ROC-derived diagnosis or a treatment threshold. ROC approval requires investigator review; its history is browser-local and is not an authoritative electronic signature.
- Custom statistical calculations were checked on numerical fixtures; they do not replace independent analysis and an approved statistical analysis plan. ROC confidence intervals, multiple comparisons, missingness, model assumptions and validation should be reviewed by a statistician.
- Native Excel structure was verified programmatically, not by launching Microsoft Excel desktop. PDF pagination verified in Chromium.
- Server-side Supabase RLS, access-role enforcement, audit immutability, production backups and disaster recovery were not audited here. Original login, sync, data format and configuration were preserved. Live restore/reset deliberately disabled. This application is a research data-entry tool, not a certified medical device or GCP/Part 11 validated system.
- The source rollback branch is backup/pre-v2-1-20261231, pointing to b89c42091eed42134cb43f890c82f5238786aaf9. This is a Git source snapshot, not a backup of Supabase patient records.

## Before formal study use
Review the approved protocol and CRF version; obtain independent clinical score and statistics verification; verify actual role and RLS policy in a separate authorized environment; run an administrator-approved backup/restore exercise against an isolated database; record study-specific acceptance testing in desktop Excel and each supported device. Use only synthetic demo mode for college presentation.


## v2.2 supplemental technical checks — 1 January 2027
Tests used a synthetic isolated browser, not production patient records.

| Test | Result |
|---|---|
| JS parsing and runtime validation fixtures (14 checks) | PASS |
| Protocol deviation: insert, review, export with audit metadata | PASS |
| Browser-only write freeze: SHA-256 fingerprint, deny persist, disable form actions, release reason | PASS |
| Advanced subgroup, Pearson correlation, box plot and forest-plot module render | PASS |
| Editable manuscript export: seven Excel worksheets parsed in openpyxl, styles and unlocked cells; Word document tables parsed in python-docx | PASS |
| Encrypted backup export and verification; no unencrypted patient data in envelope | PASS |
| Encrypted offline draft review and selected blank-field import | PASS |
| Standalone file:// offline form generated encrypted draft with network explicitly disabled | PASS |
| Theme toggle / persistence: sidebar remains at left=0, identical main offset for light and dark, desktop viewport has no horizontal overflow | PASS |
| Mobile: 390px viewport, left drawer, no horizontal document overflow | PASS |
| v2.1 regression: dashboard, screening criteria, ROC, 17-sheet editable Excel (five charts), report PDF, timeline and demo restoration | PASS |

Clinical model accuracy, statistical inference, actual production RLS, server-controlled study lock, scheduled database backups, production restore and actual Microsoft Office desktop acceptance remain outside this verification. The website supplies a local write guard and reminders, not a claim of centralized database locking or automated backup service. The offline standalone form generates encrypted draft files; existing field values are retained on import and there is no automatic batch sync. All production data, schema and login configuration were left unchanged in development and testing.
