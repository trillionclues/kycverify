# ADR-004: KYC State Machine Ordering and Simulation Strategy

## Status
Accepted

## Context
A unified KYC system must handle external verification processes, database queries, watchlist checks, and biometric matches in a robust state machine. We need a clear definition of what parts of this verification are simulated versus what real APIs would return, and why the state transitions are ordered this way.

## Decision
We enforce a strict sequential pipeline where each verification phase must succeed before the next one starts:
1. **Submitted**: Entry state when user provides ID details.
2. **Querying Central DB**: Initiates contact with central registry.
3. **Identity Retrieved**: Displays extracted official record for confirmation.
4. **Watchlist Screening**: Cross-references verified identity against PEP, sanctions, and criminal watchlists.
5. **Biometric Verification**: Validates live-captured face against the photo retrieved from the official database.
6. **Risk Assessment**: Runs mathematical evaluation based on biometric scores and database discrepancies.
7. **Approved/Rejected**: Terminal states.

Any step failure results in immediate short-circuiting to the `Rejected` state.

## Rationale
- **Dependency Flow**: You cannot screen a name on a watchlist or match a biometric face photo until you have retrieved the official record and the reference photo from the government central database (`Querying Central DB` must precede `Watchlist` and `Biometric`).
- **Liveness Verification Context**: Liveness verification matches a live camera capture against the official database picture retrieved in the `Identity Retrieved` state, establishing biometric confidence.
- **Risk Assessment as a Synthesis**: Risk assessment aggregates watchlist screening outputs, database discrepancies, and biometric match confidence. Thus, it must run last before terminal states.

### Simulated vs. Real Architecture

| Component | Simulated in Demo | Real Production Equivalent |
|---|---|---|
| **Central DB lookup** | `MockCentralKycApi` query delay + mock JSON payload returns. | Integration with government registries (e.g., NIMC/NIN, BVN, Passport APIs). |
| **Watchlist check** | Progress stream completing 3 ticks. | External providers (e.g., World-Check, LexisNexis, ComplyAdvantage) API integrations. |
| **Biometric Match** | Auto-advances after showing scanning overlay. | SDK/Service like FaceTec or Onfido running device liveness + cloud-side face comparison. |
| **Risk Scoring** | Logic computing threshold values in repository. | Internal banking compliance risk-scoring engine. |

## Consequences
- The sequential nature makes the state machine type-safe and easy to map to the UI timeline.
- The UI can easily render the timeline using the index of each state, and the native Lock Screen/Dynamic Island can display progress as a simple fraction (e.g., "Step 3 of 6").
