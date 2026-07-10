# ADR-003: Folder Structure — Feature-First Hybrid

## Status
Accepted

## Decision
Feature-first folder structure with clean-architecture layers nested inside each feature:

```
lib/
├── app/            # app-wide: router, theme, MaterialApp.router
├── core/            # cross-cutting: config, platform bridge interface, utils, constants
└── features/
    └── kyc_verification/
        ├── data/          # models (JSON), repositories (impl), mock services
        ├── domain/        # domain models, repository interfaces
        └── presentation/  # providers, screens, widgets
```

## Rationale
- **Feature-first over layer-first.** At this project's scale (one primary feature), a top-level `lib/data`, `lib/domain`, `lib/presentation` split would scatter files for the one feature across three unrelated top-level folders. Feature-first keeps everything for `kyc_verification` in one place, which matters more as the project potentially grows a second feature (e.g. the ride-hailing stretch goal reusing the update engine).
- **`data`/`domain` split still matters even at this scale.** `domain/models` (e.g. `KycSession`, `VerificationStatus`) has no knowledge of JSON serialization or where data comes from. `data/models` handles the wire format and API/mock service details. This separation is what lets `MockCentralKycApi` be swapped for a real API later without touching domain models, providers, or UI — the repository interface (in `domain/repositories`) is the seam.

## Alternative Considered
Flat layer-first structure (`lib/data`, `lib/domain`, `lib/presentation` at the top level) — rejected. Reasonable for a single-feature app that will never grow, but doesn't hold up if a second feature gets added later, and doesn't match the structure used in prior projects (MatchLog), so consistency favors feature-first here too.

## Consequence
Shared code that doesn't belong to one feature specifically (the native bridge abstraction, the logger, env config) lives in `core/`, not inside `features/kyc_verification/`. Before adding anything to `core/`, confirm it's genuinely feature-agnostic — otherwise it belongs in the feature folder instead.