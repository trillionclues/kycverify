# KYC Verify — State Machine

## Transition Diagram

```
                         ┌─────────────┐
                         │  Submitted  │
                         └──────┬──────┘
                                ▼
                       ┌────────────────┐
                       │ Querying DB    │
                       └───────┬────────┘
                                ▼
                       ┌────────────────┐
                       │ ID Retrieved   │
                       └───────┬────────┘
                                ▼
                       ┌────────────────┐
                       │  Watchlist     │
                       │  Screening     │
                       └───────┬────────┘
                                ▼
                       ┌────────────────┐
                       │  Biometric     │
                       │  Verification  │
                       └───────┬────────┘
                                ▼
                       ┌────────────────┐
                       │  Risk          │
                       │  Assessment    │
                       └───────┬────────┘
                                ▼
                      ┌─────────┴─────────┐
                      ▼                   ▼
               ┌────────────┐      ┌────────────┐
               │  Approved  │      │  Rejected  │
               └────────────┘      └────────────┘

Every state from "Querying DB" through "Risk Assessment"
can short-circuit directly to Rejected on failure:

  Querying DB ──────────────────┐
  ID Retrieved ──────────────────┤
  Watchlist Screening ───────────┼──▶ Rejected
  Biometric Verification ────────┤
  Risk Assessment ───────────────┘
```

## Transition Table

| From | To (success) | To (failure) | Failure reason examples |
|---|---|---|---|
| `submitted` | `queryingCentralDb` | — | (submission itself doesn't fail) |
| `queryingCentralDb` | `identityRetrieved` | `rejected` | ID not found in central DB |
| `identityRetrieved` | `watchlistScreening` | `rejected` | User rejects "is this you?" (`identity_mismatch`) |
| `watchlistScreening` | `biometricVerification` | `rejected` | Watchlist/PEP/sanctions hit |
| `biometricVerification` | `riskAssessment` | `rejected` | Confidence score below 0.85 threshold |
| `riskAssessment` | `approved` | `rejected` | Risk score exceeds threshold |

## Edge Case: App Closed at Biometric Stage

**Decision: restart from `submitted`, do not attempt to resume.**

Rationale:

- Biometric capture is inherently single-attempt data — a scan/liveness check, not a resumable transfer. There's no meaningful "resume" state for a face-match attempt the way there is for, say, a paused file upload. Restarting the pipeline is not a shortcut here, it reflects what the step actually *is*.
- For a demo project, resumption also adds a class of state-persistence complexity (what exactly gets persisted, for how long, and how a partially-verified identity is treated in the interim) that isn't worth solving for a portfolio piece.
- The repository stream dying with the app is expected behavior, not a bug — the same logic that makes the stream the source of truth for Android's force-kill case (see design doc §3.4) applies here.

If asked in an interview why resumption wasn't built: the answer isn't "out of scope," it's "this step doesn't have a resume concept to build."

## What Persists vs. What Doesn't

| Data | Persisted? |
|---|---|
| `KycSession` metadata (status, timestamps, session ID) | Yes — audit trail, in-memory or lightweight local store for the session's lifetime |
| `UserIdentity` (PII: name, DOB, photo, address) | No — held in memory only while the identity confirmation screen is active, discarded after |
| Verification event history (`VerificationEvent` list) | Yes, for the current session only — supports the audit trail and Live Activity progress display |