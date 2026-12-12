# Production readiness

This is a UI/interaction preview, not a validated clinical EDC system.

Before real participant data:
- Implement backend API and PostgreSQL persistence with migrations, constraints and backups.
- Enforce authentication, MFA options, password reset and session revocation.
- Enforce server-side RBAC; UI role labels are not access control.
- Implement append-only audit logging and correction workflows.
- Encrypt transport, stored data and offline device data; manage secrets securely.
- Separate direct identifiers from research datasets.
- Implement consent versioning and verification.
- Implement offline queue, idempotency, device authorization and conflict review.
- Validate all calculation logic against approved scoring documents.
- Validate de-identification, exports, codebook and data dictionary.
- Verify backup restoration, retention and incident response.
- Obtain PI confirmation of MARS-5 scoring, follow-up schedule, OISEM-P interpretation cutoffs if any, CRF variables, and sample-size discrepancy.
- Complete institutional ethics, privacy, security and deployment approvals.

## Preview limitations
- All included participant records and dashboard figures are synthetic.
- Records, assessment entries and new participants exist only in browser memory.
- CSV export is a minimal synthetic export.
- Authentication, role selector, audit and synchronization status are illustrative.
- No backend, database, production security or offline sync is implemented.
- Never enter identifiable or real clinical information into this preview.