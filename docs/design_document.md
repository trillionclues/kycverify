# KYC Verify — Design Document

Reference document for architectural constraints governing the Live Activity (iOS) and Foreground Service (Android) implementation. Written for lookup, not narrative — see the companion Medium draft for the storytelling version of this same research.

---

## 1. Platform Comparison

| Concern | iOS (ActivityKit) | Android (Foreground Service) |
|---|---|---|
| UI surface | Dynamic Island + Lock Screen widget, system-rendered | Notification shade + Lock Screen, fully developer-controlled |
| Max lifetime | 8 hours active, +4 hours stale = 12 hours total, then system-dismissed | No hard cap, but `shortService` type limits to 3 minutes |
| Background updates | Local calls work while app is foreground/briefly backgrounded; APNs push required once suspended | Service persists independent of app foreground state, once started |
| Update payload limit | 4KB per `ContentState` update | No hard limit — but keep payloads lean, this is a notification not a database |
| Kill behavior | System dims to "stale" gracefully if `staleDate` is set | User can force-kill via Android 13+ Task Manager — removes app from memory entirely |
| Process model | Widget extension runs in a separate process from the main app | Service runs in the same app process (unless declared otherwise) |
| Data sharing mechanism | App Groups (shared container) | Standard in-process communication — no separate container needed |
| Lock screen privacy control | Governed by system Live Activity rendering — no per-notification visibility flag | `VISIBILITY_PRIVATE` vs `VISIBILITY_PUBLIC`, developer-set |

---

## 2. Data Flow

```
Flutter (Dart)
    │
    ├── KycVerificationRepository exposes Stream<KycSession>
    │        │
    │        ├──▶ Flutter UI (rebuilds on each emission)
    │        │
    │        └──▶ LiveUpdateService.updateVerification()
    │                    │
    │        ┌───────────┴────────────┐
    │        ▼                        ▼
    │     iOS                      Android
    │  MethodChannel             MethodChannel
    │        │                        │
    │        ▼                        ▼
    │  KycActivityManager      KycVerificationService
    │        │                        │
    │        ▼                        ▼
    │    ActivityKit           NotificationHelper
    │        │                        │
    │        ▼                        ▼
    │  Dynamic Island /        Notification Shade /
    │  Lock Screen             Lock Screen
    │
    └──▶ Reverse flow: native tap → EventChannel/MethodChannel → Flutter navigation
```

**Key principle:** the stream is the single source of truth. The native bridge is a side effect of the stream emitting, not a separate data path — this keeps Flutter UI and native UI always in sync, and means native bridge failure never breaks the Flutter-side experience.

---

## 3. Research Answers

### 3.1 — iOS Live Activity Duration

A Live Activity can stay **active for up to 8 hours**. After it ends (or 8 hours elapses), it stays visible on the Lock Screen in a **"stale" state for up to 4 more hours** — 12 hours total — before the system dismisses it automatically.

The `staleDate` is a separate, developer-set mechanism from this hard limit: it tells iOS "if you haven't heard an update from me by this timestamp, dim the UI and mark it stale *now*." Set it to `Date.now + 120` (2 minutes) and push it forward on every update. If a step in the pipeline takes longer than expected and you don't refresh the stale date, the user sees a dimmed, frozen activity and assumes the app crashed — even if it hasn't.

**Takeaway:** the 8/12-hour window is a hard system ceiling; `staleDate` is a much shorter, developer-controlled early-warning mechanism that must be actively maintained.

### 3.2 — Background Updates Without APNs

Local `ActivityKit` calls work without a push as long as your process is alive — foreground, or briefly backgrounded before iOS suspends you. Once iOS actually suspends the process, local updates stop working entirely; from that point, updates must go through **APNs using the dedicated Live Activity push type**, sent to the push token the activity provides when started (`pushType: .token`).

**Takeaway:** a demo that never leaves the app foregrounded can fake a working Live Activity without ever solving the real problem. A production-correct implementation needs the APNs path — for this project, the mock backend should be able to simulate a push-triggered update (see Stretch Goals: fake push server) even if the full APNs pipeline isn't wired to a real server.

### 3.3 — Communication Channels: MethodChannel vs. EventChannel vs. Pigeon

| Channel | Shape of data | Use for |
|---|---|---|
| `MethodChannel` | One request → one response | "Start verification," "end verification" — fire once, get a result |
| `EventChannel` | Continuous stream, native → Flutter | Notification tap events, widget lifecycle events flowing back to Flutter over time |
| Pigeon | Code-generation layer over the above | Once the channel contract stabilizes, migrate to get type safety and eliminate string-based method name mismatches |

**Decision for this project:** start with `MethodChannel` for the request/response calls (start/update/end) and `EventChannel` for the native → Flutter tap events. Migrate to Pigeon once the bridge works end-to-end (see ADR-002).

### 3.4 — Android Foreground Service: Force-Kill and Android 14+

Since Android 13, users can open a **Task Manager** directly from the notification drawer, listing every app currently running a foreground service with a **Stop** button. Tapping Stop doesn't just kill the service — it removes the entire app from memory, clears the activity back stack, and takes the notification down with it.

**Android 14+ requirement:** `foregroundServiceType` must be declared in the manifest. For a verification flow lasting under 3 minutes, `shortService` fits — Android enforces a 3-minute cap on this type, which should shape the mock pipeline's timing budget. `specialUse` is the more permissive alternative but requires Play Store justification in production.

**Takeaway:** design the mock pipeline's total duration to comfortably fit inside `shortService`'s 3-minute window, and treat force-kill as an expected event, not an edge case — the repository stream (not the notification) must remain the source of truth so the app recovers cleanly on reopen.

### 3.5 — App Groups: Why Mandatory

The Widget Extension that renders the Dynamic Island / Lock Screen UI runs as a **separate binary in its own process**, with its own sandbox. It cannot share memory or files with the main Flutter app by default — as far as the OS is concerned, they're unrelated processes.

App Groups create a shared container (shared `UserDefaults`, shared file space) that both processes can read and write. This project's Live Activity updates flow through `ContentState`, which doesn't strictly require App Groups for the update path itself — but App Groups become necessary the moment the widget needs to display anything that doesn't fit in the 4KB ContentState payload, or needs to read data independent of an active update.

**Takeaway:** wire up the App Group early even if the first working version doesn't strictly need it — skipping it produces a bug (stale/empty widget data) with no compiler error pointing at the cause, and it's cheap to set up upfront versus expensive to debug later.

### 3.6 — KYC Ethics & Privacy: What Should Never Cross the Bridge

Rule of thumb: **the bridge payload carries only what the current UI surface needs to render, never the underlying identity record.**

Concretely, for this project:

- **Never send:** full `UserIdentity` (name, DOB, address, photo URL), raw biometric data, ID number in full.
- **Send:** step name, step index, total steps, estimated time remaining, a boolean approval result. If the user's name must appear (e.g. "Welcome, Excel" on the approved notification), send only the first name, not the full identity object.
- **Lock screen content is redacted by default** on Android (`VISIBILITY_PRIVATE`) — no PII, generic text like "Identity verification in progress."
- **Logging rule:** the mock pipeline should never log raw `UserIdentity` fields to console/Crashlytics-equivalent. Log the session ID and status transition only. This mirrors how a real KYC system would treat its own logs — a good discipline to model even in a demo, and a strong interview answer in itself.

This rule should directly inform the `toNativeBridgePayload()` DTO shape in Phase 7 — every field in that DTO should be traceable back to "the current UI surface needs this to render," not "it was convenient to include."

---

## 4. KYC Domain Overview — Simulated vs. Real

| Aspect | This project (simulated) | Real system |
|---|---|---|
| Central DB query | Mocked delay + fake data | Actual government API (NIN/BVN, Aadhaar, GOV.UK Verify) |
| Watchlist screening | Mocked pass/fail with a small failure rate | Real PEP, sanctions, and police database lookups, often via third-party providers |
| Biometric match | Mocked confidence score | Real liveness detection + face-match ML pipeline |
| Risk assessment | Mocked score | Real fraud/risk scoring model, often combining device fingerprinting, behavioral signals, and the above checks |
| Data retention | None — this is a demo, nothing persists beyond the session | Regulated retention periods, encrypted at rest, access-logged |

The point of the simulation isn't to fake real KYC infrastructure — it's to model the **shape and constraints** of a real pipeline (ordering, partial failure, PII discipline) accurately enough that the architecture would transfer to a real integration with a real KYC provider.