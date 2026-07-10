# Live Activity — KYC Identity Verification Demo: Personal Roadmap

Adjusted from the original mentoring plan based on your real constraints: 5–8 hrs/week alongside FinCode + Signature Bank onboarding, Mac + iPhone confirmed, goal is portfolio piece **and** a light onramp into native Android ahead of KMP.

---

## Working Agreement (read this before Phase 0)

- **Realistic total: ~10–13 weeks**, not the original 3–4. Weekly progress, not daily. If a week gets eaten by onboarding/family stuff, that's expected — don't treat slipping the table below as failure.
- **Phase 6 (Android native) gets extra time on purpose.** It's doing double duty — portfolio feature _and_ your actual onramp into Kotlin before KMP. Don't just get it working; sit with the manifest, lifecycle, and permission model until they're comfortable, not just functional.
- **Phases 8 and** **9 are the cut-line.** If time runs out, ship a working, documented, lightly-polished demo over a stalled attempt at the full checklist. Minimum viable polish and minimum viable testing are defined at the bottom of each of those phases below.
- **Review checkpoint at the end of every phase.** Bring me what you built; we don't move on until the checklist's met.

---

## Revised Pacing

| Phase              | Original est. | Realistic (5–8 hr/wk)                     | Flex?              |
| ------------------ | ------------- | ----------------------------------------- | ------------------ |
| 0 — Research       | 2–3 days      | ~1 week                                   | No                 |
| 1 — Scaffolding    | 1 day         | 2–3 days                                  | No                 |
| 2 — Domain Models  | 1 day         | 2–3 days                                  | No                 |
| 3 — Mock Backend   | 1–2 days      | ~1 week                                   | No                 |
| 4 — Flutter UI     | 3–5 days      | 1.5–2 weeks                               | Some               |
| 5 — iOS Native     | 4–5 days      | ~2 weeks                                  | No                 |
| 6 — Android Native | 3–4 days      | **~2 weeks (protected — don't shortcut)** | No                 |
| 7 — Bridge         | 2–3 days      | ~1 week                                   | No                 |
| 8 — Polish         | 2–3 days      | 1 week                                    | **Yes — cut-line** |
| 9 — Testing        | 2–3 days      | 1 week                                    | **Yes — cut-line** |
| 10 — Docs/Demo     | 1–2 days      | 3–4 days                                  | No                 |

---

## Chosen Scenario: Unified KYC Verification

A centralized government-managed KYC API (NIN/BVN-style) where a neobank pulls verified identity instead of the user re-uploading documents. Onboarding queries this system, runs compliance checks, and authenticates — all visualized live via iOS Live Activities/Dynamic Island and Android foreground-service notifications.

```
User submits ID → Central DB Query → Identity Retrieved → Watchlist Screening → Biometric Check → Risk Assessment → Approved / Rejected
```

**Why it's worth your time specifically:** almost no Flutter portfolios touch compliance/regtech; it mirrors problem space you already know from RemitJunction; and it forces genuine native work on both platforms rather than Flutter-only polish.

---

## Phase 0 — Research & Design Document

_~1 week_

Understand the _why_ before touching code.

### Research questions to answer in writing

1. Max duration of an iOS Live Activity? What happens on expiry?
2. Can a Live Activity update from the background without APNs — under what conditions?
3. `MethodChannel` vs `EventChannel` vs Pigeon — when does each make sense?
4. What happens to an Android foreground service notification when the user force-kills the app?
5. What are App Groups on iOS, and why does a Flutter app need them for Live Activities?
6. In a real unified KYC system, what would the central API return — and what would it deliberately _not_ return, for privacy/security reasons?
7. What is PEP (Politically Exposed Person) screening, and why do fintechs care?

### Deliverables

- [ ] `docs/design_document.md` — platform comparison table, data flow diagram, KYC state machine, constraints per platform, KYC domain overview
- [ ] `docs/adr/001-state-management.md` — why Riverpod with codegen
- [ ] `docs/adr/002-channel-strategy.md` — MethodChannel first, Pigeon later
- [ ] `docs/adr/003-folder-structure.md` — feature-first hybrid
- [ ] `docs/adr/004-kyc-state-machine.md` — why this state ordering, what's simulated vs. real

---

## Phase 1 — Flutter Project Scaffolding

_2–3 days_

Skeleton only — no features.

### Architecture

```
lib/
├── app/                    # MaterialApp.router, GoRouter, theme
├── core/
│   ├── config/             # dev/mock/prod
│   ├── platform/           # abstract native bridge interface
│   ├── utils/               # logger, Result<T,E>
│   └── constants/
└── features/kyc_verification/
    ├── data/                # models, repositories, mock services
    ├── domain/              # domain models, repository interfaces
    └── presentation/        # @riverpod providers, screens, widgets
```

### Neobank visual identity

| Element            | Value                                      |
| ------------------ | ------------------------------------------ |
| Primary background | Deep navy `#0A0E27` / near-black `#0D0D0D` |
| Card surface       | Elevated dark `#1A1A2E` with subtle border |
| Accent             | Electric blue `#4A90FF` or teal `#00D9A6`  |
| Success            | Emerald `#00C48C`                          |
| Error/Rejected     | Coral `#FF4757`                            |
| Typography         | Inter or Outfit                            |

### Deliverables

- [ ] `flutter create` with proper org name
- [ ] Folder structure + Riverpod codegen (`riverpod_annotation`, `riverpod_generator`, `build_runner`) wired and running
- [ ] Dark theme + color system
- [ ] GoRouter with placeholder screens (Splash → Onboarding → Verification → Home)
- [ ] Env config (dev/mock), logger, `Result<T, E>`

### Review checklist

- [ ] App runs, dark splash renders
- [ ] `build_runner build` succeeds clean
- [ ] Every pubspec dependency justified
- [ ] Can explain `data/models` vs `domain/models`

---

## Phase 2 — Domain Models & State Machine

_2–3 days_

Model the lifecycle before any UI.

```
Submitted → Querying DB → ID Retrieved → Watchlist Screening → Biometric Verify → Risk Assessment → Approved/Rejected
                (any step can fail → Rejected)
```

| State                   | Data carried                                 | Notes                                                  |
| ----------------------- | -------------------------------------------- | ------------------------------------------------------ |
| `submitted`             | idNumber, idType, timestamp                  | User just submitted their national ID                  |
| `queryingCentralDb`     | idNumber, estimatedSeconds                   | Calling the government KYC API                         |
| `identityRetrieved`     | UserIdentity (name, DOB, photo URL, address) | User's identity has been retrieved from the central DB |
| `watchlistScreening`    | checksCompleted, totalChecks                 | PEP, sanctions, police DB lookups                      |
| `biometricVerification` | biometricType, matchConfidence               | Liveness/selfie match against retrieved photo          |
| `riskAssessment`        | riskScore, riskFactors                       | Automated scoring                                      |
| `approved`              | verificationId, approvedAt, tier             | KYC level granted (Basic/Enhanced)                     |
| `rejected`              | reason, rejectedAt, canRetry                 | Why, and whether user can try again                    |

### Questions to think through

1. `VerificationStatus`: Freezed sealed class or enum + associated data? What does Freezed buy you?
2. `UserIdentity` holds sensitive PII — how do you handle it in memory? Persist locally at all?
3. Track full state-transition history, or just current state? Tradeoffs for the Live Activity.
4. How do you represent "3 of 5 checks complete" — part of status, or separate metadata?

### Deliverables

- [ ] `VerificationStatus` Freezed sealed class
- [ ] `UserIdentity` domain model
- [ ] `KycSession` top-level model (input + status + timestamps)
- [ ] `VerificationEvent` for audit-trail history
- [ ] Unit tests: transitions + serialization

---

## Phase 3 — Mock Backend & Repository

_~1 week_

```
MockCentralKycApi → MockWatchlistService → MockBiometricService
                          ↓
        KycVerificationRepository (exposes Stream<KycSession>)
                          ↓
        KycVerificationProvider (@riverpod)
```

> The `Stream<KycSession>` is the single source of truth feeding both the Flutter UI and the native Live Activity/notification bridge simultaneously.

### Mock behavior

- `MockCentralKycApi`: 3–5s delay, 5% "ID not found" chance
- `MockWatchlistService`: 2–4s, emits per-check progress, 3% watchlist-hit chance
- `MockBiometricService`: 2–3s, confidence score, 0.85+ passes

### Questions

1. `Timer.periodic` vs chained `Future.delayed` — difference for cancellation?
2. How do you make the mock configurable enough to demo both happy-path and rejection live?
3. If the app closes mid-verification, does the stream resume or restart?
4. Client-driven vs server-driven pipeline in a real system — tradeoffs?

### Deliverables

- [ ] `MockCentralKycApi`, `MockWatchlistService`, `MockBiometricService`
- [ ] `KycVerificationRepository` exposing `Stream<KycSession>`
- [ ] `@riverpod` provider
- [ ] Feature flags: approval rate, speed, failure points
- [ ] Unit tests per service + repository

---

## Phase 4 — Flutter UI (Neobank Onboarding)

_1.5–2 weeks_

### Screens

| Screen                | Purpose                                              |
| --------------------- | ---------------------------------------------------- |
| Splash/Welcome        | Brand intro, "Open Account" CTA                      |
| ID Input              | ID type select (NIN/BVN/Passport), format validation |
| Identity Confirmation | Retrieved data + photo — "Is this you?"              |
| Biometric Capture     | Simulated camera, face guide overlay                 |
| Verification Progress | Animated real-time timeline                          |
| Approved              | Celebration, tier granted                            |
| Rejected              | Reason + retry if applicable                         |

### UX requirements

- Animated vertical step indicator (completed/current/pending)
- Elapsed + estimated remaining time per step
- Haptic pulse on step completion
- Shimmer skeletons while identity loads
- Camera preview placeholder with animated scanning effect
- Glassmorphism cards, subtle gradients, hero transitions on the identity photo

### Questions

1. How does the progress screen stay in sync with the repository stream?
2. Identity confirmation shows PII — how would you block screenshots in production? (`FlutterSecureScreen`)
3. `AnimatedList` vs `ImplicitlyAnimatedWidget` vs manual `AnimationController` for the step indicator?
4. Camera lifecycle vs Flutter app lifecycle if backgrounded mid-capture?

### Deliverables

- [ ] All 7 screens built, dark theme applied throughout
- [ ] Haptics on transitions, skeleton loading, smooth page transitions

---

## Phase 5 — iOS Native: ActivityKit + Live Activities

_~2 weeks_

The core showcase — take your time.

### Learning objectives

- ActivityKit (lifecycle manager) vs WidgetKit (SwiftUI rendering for Lock Screen/Dynamic Island)
- App Groups — shared container since the widget extension is a **separate process**
- Attributes (static) vs ContentState (dynamic) — Apple enforces the split so attributes never trigger re-renders
- Dynamic Island regions: `minimal`, `compactLeading`, `compactTrailing`, `expanded`

### Architecture

```
Flutter (Dart)
    ▼ MethodChannel("com.example.kycverify/verification")
iOS Native (Swift)
    ├── KycActivityManager.swift
    ├── KycVerificationAttributes.swift
    └── FlutterMethodChannelHandler.swift
Widget Extension (SwiftUI)
    ├── KycWidgetBundle.swift
    ├── KycLiveActivity.swift
    └── Info.plist  (NSSupportsLiveActivities = YES)
```

### What each Dynamic Island region shows

| Region           | Content                                                     |
| ---------------- | ----------------------------------------------------------- |
| Compact leading  | shield icon / bank logo                                     |
| Compact trailing | "Verifying... 3/5"                                          |
| Expanded         | step name, progress bar, checklist, ETA                     |
| Lock Screen      | full timeline, current step highlighted, user name, ID type |
| Minimal          | pulsing shield icon                                         |

```swift
struct KycVerificationAttributes: ActivityAttributes {
    let userName: String
    let idType: String
    let sessionId: String
}

struct ContentState: Codable, Hashable {
    let currentStep: String
    let stepIndex: Int
    let totalSteps: Int
    let stepLabel: String
    let estimatedSecondsRemaining: Int
    let isComplete: Bool
    let isApproved: Bool?
}
```

### Key things to actually understand before coding

- Attributes describe _what_ is being verified; ContentState describes _where_ in the pipeline — Apple optimizes rendering on that split.
- 4KB ContentState payload limit — never send the full `UserIdentity` through it.
- Stale date: `Date.now + 120`, refreshed on every update, so iOS dims the activity if your app crashes mid-flow.

### Deliverables

- [ ] Widget extension target + App Group on both main app and extension
- [ ] `KycVerificationAttributes` with correct static/dynamic split
- [ ] SwiftUI views for all Dynamic Island regions + Lock Screen
- [ ] `KycActivityManager` (start/update/end)
- [ ] MethodChannel handler bridging Flutter → Swift
- [ ] Renders and updates live on your iPhone
- [ ] Stale date handled

### Common mistakes to avoid

- Forgetting `NSSupportsLiveActivities = YES`
- Both targets not in the same App Group
- Trying to mutate attributes post-creation (they're immutable)
- Exceeding the 4KB ContentState limit
- Not handling denied Live Activity permission

---

## Phase 6 — Android Native: Foreground Service + Notifications

_~2 weeks — protected, don't shortcut this one_

This is your actual onramp into native Android ahead of KMP, not just a feature to check off. Sit with the manifest, lifecycle, and permission model until they're comfortable.

### Learning objectives

- Why foreground services exist for persistent background work
- Notification channels (required since Android 8.0)
- `RemoteViews` for a custom rich progress layout
- `PendingIntents` for notification-tap routing
- Lock screen visibility: `VISIBILITY_PUBLIC` vs `VISIBILITY_PRIVATE` — critical here, since this is KYC data

### Architecture

```
Flutter (Dart)
    ▼ MethodChannel("com.example.kycverify/verification")
Android Native (Kotlin)
    ├── KycVerificationService.kt
    ├── NotificationHelper.kt
    ├── KycBroadcastReceiver.kt
    └── FlutterMethodChannelHandler.kt
```

### What the notification shows per state

| State           | Content                                         |
| --------------- | ----------------------------------------------- |
| Submitted       | "Identity verification started" — indeterminate |
| Querying DB     | "Querying national identity database..."        |
| ID Retrieved    | "Identity found — confirming details" — 2/6     |
| Watchlist       | "Running security checks... 2/3" — 3/6          |
| Biometric       | "Verifying biometrics..." — 4/6                 |
| Risk Assessment | "Calculating risk score..." — 5/6               |
| Approved        | "✓ Identity verified — Welcome!" — dismissible  |
| Rejected        | "Verification unsuccessful — Tap for details"   |

> **Security:** Never show name/DOB/PII on lock screen. `VISIBILITY_PRIVATE` + redacted text only: "Identity verification in progress."

### Key things to actually understand

- Foreground service vs plain notification: a plain notification can be dismissed and the process killed; a foreground service tells Android "user-initiated work, keep it alive."
- `foregroundServiceType` (Android 14+) — research whether `shortService` or `specialUse` fits.
- Android 13+ `POST_NOTIFICATIONS` runtime permission — handle denial gracefully.
- Must stop the service on completion (approved or rejected) — leaving it running drains battery and gets flagged.

### Deliverables

- [ ] Notification channel created idempotently at startup
- [ ] `KycVerificationService` with full lifecycle
- [ ] `NotificationHelper` with real-time progress updates
- [ ] MethodChannel handler bridging Flutter → Kotlin
- [ ] Notification tap → opens app at verification screen
- [ ] `VISIBILITY_PRIVATE` set (security)
- [ ] `POST_NOTIFICATIONS` permission handling
- [ ] Service stopped on completion
- [ ] Manifest declarations correct

### Common mistakes to avoid

- Forgetting the service declaration in `AndroidManifest.xml`
- Missing `foregroundServiceType` (crashes on Android 14+)
- Re-creating the notification channel on every launch
- Leaving the foreground service running after completion
- PII visible on the lock screen

---

## Phase 7 — Flutter ↔ Native Bridge (Unified)

_~1 week_

```dart
abstract class LiveUpdateService {
  Future<void> startVerification(KycSession session);
  Future<void> updateVerification(KycSession session);
  Future<void> endVerification(String sessionId, {required bool approved});
  Stream<LiveUpdateEvent> get events;
}

@riverpod
LiveUpdateService liveUpdateService(Ref ref) {
  if (Platform.isIOS) return IOSLiveUpdateService();
  if (Platform.isAndroid) return AndroidLiveUpdateService();
  return NoOpLiveUpdateService();
}
```

### Questions

1. Full `KycSession` across the bridge, or a simplified DTO? Serialization tradeoffs?
2. If native fails (e.g. Live Activity permission denied) — silent degrade or surface an error?
3. What events flow native → Flutter (e.g. notification tap → navigate)?

> **Migration path:** MethodChannel first for speed; migrate to Pigeon once the bridge works end-to-end. Good interview talking point either way.

### Deliverables

- [ ] `LiveUpdateService` abstract interface + both platform implementations
- [ ] Bidirectional communication (native tap → Flutter navigation)
- [ ] Graceful degradation when native features unavailable

---

## Phase 8 — Production Polish

_1 week — cut-line phase_

**Minimum viable polish (do this even if time is tight):**

- [ ] Haptics on step completion
- [ ] Basic error states (ID not found, service unavailable, network error + retry)
- [ ] Dark mode verified on every screen
- [ ] Sensitive identity data cleared from memory after verification completes

**Full polish (if time allows):**

- [ ] Staggered fade-in on timeline, animated shield/checkmark on approval
- [ ] Shimmer on identity confirmation card
- [ ] Accessibility labels + contrast check
- [ ] Custom app icon + native splash
- [ ] Localization (English + one other locale)
- [ ] Offline banner + graceful degradation
- [ ] Analytics hooks: `verification_started`, `step_completed`, `verification_result`

---

## Phase 9 — Testing Strategy

_1 week — cut-line phase_

**Minimum viable testing (protect this even if short on time):**

- [ ] Domain model state transitions + serialization
- [ ] Repository stream behavior (mocked services)

**Full testing (if time allows):**
| Layer | What to test | Tool |
|---|---|---|
| Mock services | Timing, failure injection | `flutter_test` |
| Providers | Riverpod state logic | `ProviderContainer` |
| Widgets | Key screens per state | widget tests |
| Integration | Full happy-path flow | `integration_test` |
| Native iOS | ActivityKit manager (stretch) | XCTest |
| Native Android | Service lifecycle (stretch) | JUnit |

---

## Phase 10 — Documentation & Demo

_3–4 days_

- [ ] `README.md` — overview, screenshots, architecture diagram, setup, stack
- [ ] Architecture diagram (Mermaid): layers, data flow, platform bridge
- [ ] Sequence diagram: Flutter → Native → OS for a full verification run
- [ ] KYC domain explainer: what's simulated vs. how real systems work
- [ ] Screen recordings: iOS Dynamic Island + Android notification side-by-side
- [ ] README GIFs: verification flow, Dynamic Island states, lock screen
- [ ] ADRs finalized with rationale

---

## Stretch Goals (only after 0–10 are solid)

- [ ] Pigeon migration
- [ ] Debug-menu feature flags for speed/failure rate
- [ ] Fake push server simulating APNs push-to-update
- [ ] Custom Android `RemoteViews` layout matching the iOS look
- [ ] CI pipeline (GitHub Actions: analyze, test, build_runner)
- [ ] Xcode previews for all Dynamic Island states
- [ ] Reuse the update engine for a second domain (ride-hailing, delivery)
- [ ] Retry flow after rejection with corrected ID

---

## How We'll Work Together

1. You tell me which phase you're starting.
2. You implement — I answer questions, review approach, help debug.
3. You show me what you built — I review for architecture, edge cases, security, production-readiness.
4. We move to the next phase only when the review checklist is met.

When ready, tell me you want to start **Phase 0**, and I'll give you the specific research prompts and links to work through for the design doc.
