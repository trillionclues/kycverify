# KYC Verify — Implementation Details (Companion to DOC.md)

This document supplements [DOC.md](file:///Users/excel.nwachukwu/Documents/projects/kycverify/DOC.md) with implementation details that were identified as gaps. Reference this alongside DOC.md — it doesn't repeat what DOC.md already covers.

---

## Phase 1 — Riverpod Codegen Setup

### Exact Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0

dev_dependencies:
  riverpod_generator: ^2.6.3
  riverpod_lint: ^2.6.3 # Catches Riverpod-specific antipatterns at compile time
  build_runner: ^2.4.13
  freezed: ^2.5.7
  json_serializable: ^6.8.0
  custom_lint: ^0.7.0 # Required by riverpod_lint
```

> [!NOTE]
> Pin to exact major.minor versions, not `^2.x`. Riverpod codegen + Freezed + build_runner must be version-compatible or `build_runner` will fail with cryptic errors.

### Codegen Style — What to Use and What to Avoid

```dart

// For async data fetching (auto-dispose by default)
@riverpod
Future<UserIdentity> userIdentity(Ref ref, String idNumber) async {
  final repo = ref.watch(kycRepositoryProvider);
  return repo.fetchIdentity(idNumber);
}

// For stateful logic (Notifier — replaces StateNotifier)
@riverpod
class KycVerification extends _$KycVerification {
  @override
  KycSession build() => KycSession.initial();

  Future<void> startVerification(String idNumber, IdType idType) async {
    state = state.copyWith(status: VerificationStatus.submitted());
    // ... pipeline logic
  }
}

// For long-lived providers that survive navigation (keepAlive)
@Riverpod(keepAlive: true)
class AppSettings extends _$AppSettings {
  @override
  AppSettings build() => AppSettings.defaults();
}
```

### Development Workflow

```bash
# Watches for changes and regenerates
dart run build_runner watch --delete-conflicting-outputs

# One-time build (CI, pre-commit)
dart run build_runner build --delete-conflicting-outputs
```

> [!WARNING]
> Every file with `@riverpod` or `@freezed` annotations needs a `part` directive:
>
> ```dart
> // In kyc_verification_provider.dart
> part 'kyc_verification_provider.g.dart';
>
> // In verification_status.dart (Freezed)
> part 'verification_status.freezed.dart';
> part 'verification_status.g.dart';  // Only if also using @JsonSerializable
> ```
>
> Forget the `part` line → build_runner generates nothing → no compile error, just silent failure. This is the #1 gotcha.

### analysis_options.yaml Setup

```yaml
analyzer:
  plugins:
    - custom_lint # Enables riverpod_lint rules

  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"
```

---

## Phase 2 — Learning Objectives

Before writing any domain model code, you should be able to answer:

### Conceptual Foundation

- **Why state machines for compliance?** A KYC pipeline has strict ordering — you can't run biometric verification before you have the reference photo from the central DB. A state machine enforces this ordering at the type level. If your model allows `biometricVerification` before `identityRetrieved`, your model is wrong.
- **Why Freezed sealed classes over enums?** Dart enums can hold data (enhanced enums), but they can't enforce _different_ data per variant. `submitted` carries `idNumber` + `timestamp`; `watchlistScreening` carries `checksCompleted` + `totalChecks`. Freezed sealed classes give you exhaustive pattern matching + per-variant fields + immutability + `copyWith` + serialization — all generated.
- **What data do you persist vs. discard?** `UserIdentity` contains PII (name, DOB, photo, address). In a production app you'd hold it in memory only during the confirmation screen, then discard it. Never persist PII to `SharedPreferences` or unencrypted storage. The `KycSession` metadata (status, timestamps, session ID) _can_ be persisted for audit trail. This is a real compliance concern — be ready to explain it.

### Security Thinking

- What happens if someone takes a screenshot of the identity confirmation screen? (Production: use `FlutterSecureScreen` or platform flags to block capture)
- What happens if the app is backgrounded with PII in memory? (Production: clear sensitive fields in `didChangeAppLifecycleState`)
- Should `UserIdentity.toString()` print the actual data? (No — override it to redact)

---

## Phase 3 — Learning Objectives

Before writing mock services and the repository, you should be able to answer:

### Repository Pattern

- **What does the repository abstract?** It hides _where_ data comes from. The provider doesn't know if the identity came from a mock, a REST API, a GraphQL endpoint, or a local cache. This lets you swap `MockCentralKycApi` for a real API later without changing any UI or provider code.
- **Why `Stream<KycSession>` and not polling?** The verification pipeline is inherently push-based — each step completes asynchronously and the next step starts. A stream models this naturally. Polling would mean asking "are we done yet?" every N seconds, wasting resources and adding latency. The stream approach also maps directly to how you'll feed the Live Activity: each stream event triggers both a UI rebuild and a native bridge update.

### Streams & Cancellation

- **What happens if the user cancels mid-verification?** You need to cancel the stream subscription _and_ any pending `Future.delayed` timers. If you use `StreamController`, you need to close it. If you chain `Future.delayed` calls, you need a cancellation flag or use `CancelableOperation` from `package:async`.
- **What happens if the user closes the app mid-verification?** The stream dies. On reopen, you have two choices: restart from the beginning (simpler, acceptable for a demo) or persist the last known state and resume (production-grade, harder). For this project, restarting is fine — but you should be able to explain _why_ you chose that and what resumption would require.

### Mock Configurability

- **Why configurable mocks matter for demos:** You'll want to show both the happy path (approved) and the rejection path during a presentation or recording. Hard-coding a 5% failure rate means you'd need ~20 attempts to hit a rejection. Feature flags like `MockConfig(alwaysApprove: true)` or `MockConfig(failAtStep: watchlistScreening)` let you control the outcome deterministically.

---

## Phase 4 — UI Screen-Level Detail

### Screen 1: Splash / Welcome

- Full-screen dark background with animated neobank logo (consider `Lottie` or a custom `AnimationController` with scale + fade)
- Tagline: "Banking. Verified." or similar — single line, typography-forward
- Primary CTA: "Open Account" button — large, rounded, accent-colored with subtle glow/shadow
- Secondary link: "Already have an account? Sign in"
- No navigation chrome — this is an immersive entry point

### Screen 2: ID Input

- **ID Type Selector**: Segmented control or chip group for NIN / BVN / Passport
- **ID Number Field**: Text input with format validation per type:
  - NIN: 11 digits
  - BVN: 11 digits
  - Passport: alphanumeric, 9 characters
- **Real-time validation**: Field border changes color on valid/invalid, helper text shows format hint
- **Submit button**: Disabled until validation passes, accent color when active
- **Keyboard**: Numeric for NIN/BVN, alphanumeric for Passport — switch `keyboardType` based on selected ID type

### Screen 3: Identity Confirmation

- **Premium card component** showing:
  - Retrieved photo (circular avatar, bordered, with subtle shadow)
  - Full name (large, bold)
  - Date of birth (secondary text)
  - Address (secondary text, truncated with expand option)
  - ID type + number (muted, bottom of card)
- **Glassmorphism card**: Semi-transparent background with blur, thin border, elevated shadow
- **Two CTAs**:
  - "Yes, this is me" — primary, accent colored
  - "This isn't me" — text button, subtle — triggers rejection with reason `identity_mismatch`
- **Shimmer skeleton** while data loads (card shape with animated gradient placeholder)
- **Hero animation**: The photo should hero-animate from this screen to the verification progress screen

### Screen 4: Biometric Capture

- **Camera preview area**: Rounded rectangle (not full screen), centered
  - For the demo: use a static placeholder image or `Container` with gradient, not an actual camera — avoids camera permission complexity
- **Face guide overlay**: Oval outline (dashed or glowing) positioned over the preview area indicating where the face should be
- **Animated scanning effect**: A horizontal line sweeping top-to-bottom across the preview area, or a pulsing border effect — indicates "processing"
- **Instruction text**: "Position your face within the frame" → transitions to "Scanning..." → "Match found ✓"
- **Auto-advance**: After 2–3 seconds of "scanning", automatically advance to the next step (no manual capture button needed for the demo)

### Screen 5: Verification Progress

- **Vertical timeline** with 6 steps, each showing:
  - Status icon: ✓ (completed, green) / ⏳ (current, pulsing accent) / ○ (pending, muted)
  - Step label: "Watchlist Screening"
  - Subtitle: "Checking PEP, sanctions, and police databases"
  - Elapsed time for completed steps: "Completed in 3.2s"
  - For current step: estimated remaining time, animated progress indicator
- **Staggered animation**: Each step fades/slides in as it becomes current
- **Overall progress bar** at the top: thin accent-colored bar filling left-to-right
- **Status text**: "Verifying your identity — Step 3 of 6"

### Screen 6: Approved

- **Shield checkmark icon**: Large, animated (scale up + fade in, or Lottie)
- **"Welcome, [Name]"** — personalized, large typography
- **Account tier badge**: "Enhanced KYC ✓" or "Basic KYC ✓" — styled as a chip/badge
- **Verification ID**: Small, muted text at the bottom — "Ref: VRF-2024-XXXX"
- **Confetti or particle animation**: Subtle, fintech-appropriate (not childish — think slow-falling dots or a brief shimmer)
- **CTA**: "Continue to Dashboard" — transitions to a placeholder home screen

### Screen 7: Rejected

- **Shield X icon**: Red accent, animated
- **"Verification Unsuccessful"** — clear, not aggressive
- **Reason card**: Explains why — "Your identity could not be verified against the central database" or "Watchlist match detected"
- **Can retry?**: If `canRetry == true`, show "Try Again with Different ID" button. If `false`, show "Contact Support" with a mock support email/link.

---

## Phase 5 — Native Concept Deep-Dive (iOS)

### Why Apple Designed ActivityKit This Way

**Attributes vs ContentState — the mechanism, not just the rule:**

Apple's rendering pipeline for the Dynamic Island and Lock Screen is heavily optimized for battery. Here's what actually happens under the hood:

1. When you create a Live Activity, iOS takes your `Attributes` and **caches them** — they're rendered once and composited as a static layer.
2. `ContentState` updates trigger a **partial re-render** of only the dynamic portions.
3. If Attributes could change, iOS would need to re-render the _entire_ Live Activity view on every update — defeating the optimization.

This is why Apple enforces the separation: it's not just a design preference, it's a **rendering performance constraint**. In an interview, saying "Apple separates them for rendering optimization" is much stronger than "Apple says attributes are immutable."

**Why App Groups — the process boundary:**

When you add a Widget Extension target in Xcode, it creates a **separate binary** that runs in its own process with its own sandbox. Your main Flutter app and the widget extension:

- Cannot share memory
- Cannot share files (each has its own sandbox)
- Cannot communicate via notifications or delegates

App Groups create a **shared container** — a directory on disk that both processes can read/write. This is the _only_ way to pass data between them (apart from ActivityKit's ContentState updates, which are limited to 4KB).

In practice for this project:

- The Flutter app writes transfer state to `UserDefaults(suiteName: "group.com.yourname.kycverify")`
- The widget extension reads from the same `UserDefaults`
- But you won't actually _need_ App Groups for basic Live Activity updates (ContentState handles it) — you'd need them if the widget extension needed to display data that doesn't fit in 4KB or if you wanted the widget to show data independently of Live Activity updates

**Stale date — why it matters:**

If your app crashes mid-verification, the Live Activity would show "Verifying... 3/5" forever. The stale date tells iOS: "if you haven't heard from me in 2 minutes, dim this activity." This is:

- A UX safety net (user sees stale indicator, knows something went wrong)
- A system resource protection (iOS can eventually reclaim the activity)
- A signal to the user to reopen the app

```swift
// On every update, push the stale date forward
let updatedState = ContentState(currentStep: "watchlistScreening", ...)
let alertConfig = AlertConfiguration(/* ... */)

await activity.update(
    ActivityContent(state: updatedState, staleDate: Date.now + 120),
    alertConfiguration: alertConfig
)
```

---

## Phase 6 — Native Concept Deep-Dive (Android)

### Why Android's Approach Is Fundamentally Different

**The philosophical difference:**

iOS gives you a _dedicated UI surface_ (Dynamic Island, Lock Screen widget) that the system manages. You provide data, Apple renders it within strict constraints.

Android gives you _notification infrastructure_ that you control entirely. You build the notification, update it, style it, decide what shows on the lock screen. More power, more responsibility, more ways to get it wrong.

This maps to the broader platform philosophy: iOS constrains developers to guarantee UX consistency; Android gives developers freedom and trusts them (or doesn't — hence the increasing restrictions with each version).

**Foreground Service — what it actually does:**

When you start a foreground service, three things happen:

1. Android shows a persistent notification that the user cannot dismiss (they can hide it, but the system won't remove it)
2. Android marks your process as "foreground-equivalent" — the OOM killer won't target it even under memory pressure
3. Your process gets more CPU time and fewer restrictions than a background process

Without a foreground service, if the user switches to another app:

- Android 8+: Your background execution is limited to ~10 minutes
- Android 12+: Even stricter — background starts are restricted
- Your notification can be dismissed, and the system may kill your process at any time

**`foregroundServiceType` — Android 14+ requirement:**

Android 14 introduced mandatory service type declarations. You must declare in `AndroidManifest.xml` what _kind_ of foreground work you're doing:

```xml
<service
    android:name=".KycVerificationService"
    android:foregroundServiceType="shortService"
    android:exported="false" />
```

For a KYC verification (short-lived, user-initiated, completes in < 3 minutes):

- `shortService` fits best — Android limits it to 3 minutes, which is perfect for our pipeline
- If you exceed 3 minutes, Android stops the service — design your mock timing to complete within this window
- Alternative: `specialUse` — more permissive but requires Play Store justification in production

**Lock screen security — why `VISIBILITY_PRIVATE` is non-negotiable for KYC:**

```kotlin
// ❌ NEVER for KYC — exposes PII on lock screen
notification.visibility = NotificationCompat.VISIBILITY_PUBLIC
// Lock screen shows: "Verifying John Doe, NIN: 12345678901"

// ✅ Always for KYC — shows redacted version on lock screen
notification.visibility = NotificationCompat.VISIBILITY_PRIVATE
// Lock screen shows: "Identity verification in progress"
// Full content only visible after unlock
```

On a borrowed phone, a coffee shop, a shoulder surfer — the lock screen is a public surface. Showing "Verifying John Doe" on it is a PII leak. This is a real compliance concern that interviewers will probe if you mention KYC.

**Stopping the service — why it's critical:**

```kotlin
// When verification completes (approved or rejected):
stopForeground(STOP_FOREGROUND_REMOVE)  // Remove the persistent notification
stopSelf()                                // Stop the service

// Then show a regular (dismissible) notification with the result
notificationHelper.showResultNotification(isApproved = true)
```

If you forget `stopSelf()`, the foreground service keeps running. The user sees a persistent notification for a completed verification. Battery drains. Google Play's vitals dashboard flags your app. In an interview: "I made sure to stop the foreground service on terminal states and transition to a regular dismissible notification for the result."

---

## Phase 7 — Bridge Data Flow

### The Fan-Out Pattern

This is the key architectural insight of the bridge: **one stream drives two outputs**.

```
┌─────────────────────────────────────────────────────────────────┐
│                        Flutter (Dart)                            │
│                                                                  │
│  User taps "Verify"                                             │
│       │                                                          │
│       ▼                                                          │
│  KycVerificationProvider.startVerification()                     │
│       │                                                          │
│       ▼                                                          │
│  KycVerificationRepository.verify()                              │
│       │                                                          │
│       ▼                                                          │
│  Stream<KycSession> ─────────┬───────────────────────────┐      │
│                               │                           │      │
│                    ┌──────────▼──────────┐    ┌───────────▼───┐  │
│                    │   Flutter UI        │    │ LiveUpdate     │  │
│                    │   (rebuilds on      │    │ Service        │  │
│                    │    each emission)   │    │ .update()      │  │
│                    └─────────────────────┘    └───────┬───────┘  │
│                                                       │          │
└───────────────────────────────────────────────────────┼──────────┘
                                                        │
                            ┌───────────────────────────┤
                            │                           │
                 ┌──────────▼──────────┐    ┌───────────▼──────────┐
                 │        iOS          │    │       Android         │
                 │                     │    │                       │
                 │  MethodChannel      │    │  MethodChannel        │
                 │       │             │    │       │                │
                 │       ▼             │    │       ▼                │
                 │  KycActivity        │    │  KycVerification      │
                 │  Manager.swift      │    │  Service.kt           │
                 │       │             │    │       │                │
                 │       ▼             │    │       ▼                │
                 │  ActivityKit        │    │  NotificationManager  │
                 │       │             │    │       │                │
                 │       ▼             │    │       ▼                │
                 │  ┌────────────┐    │    │  ┌────────────────┐   │
                 │  │ Dynamic    │    │    │  │ Notification   │   │
                 │  │ Island     │    │    │  │ Shade + Lock   │   │
                 │  │ + Lock     │    │    │  │ Screen         │   │
                 │  │ Screen     │    │    │  │                │   │
                 │  └────────────┘    │    │  └────────────────┘   │
                 └─────────────────────┘    └───────────────────────┘
```

### Why This Matters Architecturally

The provider listens to the repository stream **once**. On each emission, it:

1. Updates its own state → triggers Flutter UI rebuild
2. Calls `liveUpdateService.updateVerification(session)` → triggers native UI update

The native bridge is a **side effect** of the stream, not a separate data path. This means:

- The Flutter UI and the native surface are always in sync (same stream event drives both)
- If the native bridge fails (permission denied, system limit), the Flutter UI still works
- Testing is simpler — you test the stream behavior once, not separately for UI and native

### The Reverse Flow (Native → Flutter)

When the user taps the notification or Dynamic Island:

```
User taps Dynamic Island / Notification
       │
       ▼
Native receives tap intent
       │
       ▼
EventChannel / MethodChannel → Flutter
       │
       ▼
LiveUpdateService.events stream emits LiveUpdateEvent.userTapped
       │
       ▼
Provider / Router navigates to Verification Progress screen
```

This reverse flow is why `LiveUpdateService` exposes a `Stream<LiveUpdateEvent>` — it's not just push (Flutter → Native), it's also pull (Native → Flutter) for user interactions with the OS-level UI.

### Serialization Across the Bridge

```dart
// What crosses the MethodChannel:
// NOT the full KycSession object — simplified DTO

Map<String, dynamic> toNativeBridgePayload(KycSession session) => {
  'sessionId': session.id,
  'userName': session.userName,          // For Attributes (iOS) / notification title
  'idType': session.idType.name,         // For Attributes (iOS)
  'currentStep': session.status.name,    // "watchlistScreening"
  'stepIndex': session.status.stepIndex, // 3
  'totalSteps': 6,
  'stepLabel': session.status.label,     // "Watchlist Screening"
  'estimatedSeconds': session.status.estimatedSecondsRemaining,
  'isComplete': session.isTerminal,
  'isApproved': session.isApproved,      // null if in progress
};
```

> [!IMPORTANT]
> Keep the bridge payload flat and primitive (`String`, `int`, `bool`, `null`). MethodChannel serializes via `StandardMessageCodec` which handles these types natively. Nested objects, enums, and custom types need manual conversion. This is one of the reasons Pigeon is better — it generates the serialization code for you.
