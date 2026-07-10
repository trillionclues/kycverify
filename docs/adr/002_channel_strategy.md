# ADR-002: Channel Strategy — MethodChannel First, Pigeon Later

## Status
Accepted

## Decision
Start with `MethodChannel` (request/response) and `EventChannel` (native → Flutter streams) for the Flutter ↔ native bridge. Migrate to Pigeon once the bridge is working end-to-end on both platforms.

## Rationale
- **Speed of iteration now.** MethodChannel requires no code generation step — faster to wire up, faster to debug while the contract (what data crosses the bridge, in what shape) is still changing.
- **Type safety later, when it's worth it.** Pigeon's value — generated, type-safe Dart/Swift/Kotlin code from a single contract file — matters most once the contract has stabilized. Introducing it too early means regenerating code every time the payload shape changes during initial development.
- **Interview narrative.** The MethodChannel → Pigeon migration is a legitimate engineering decision to be able to explain, not just a shortcut — "get it working, then make it safe" is a defensible sequencing for a bridge whose contract wasn't yet settled.

## Alternative Considered
Starting with Pigeon from day one — rejected for this project. It's the more "correct" long-term choice, but the upfront regeneration overhead isn't worth it while the `KycSession` → bridge DTO shape is still being finalized in Phase 2–3.

## Consequence
Every string-based method/channel name is a manual synchronization point between Dart and native code until the Pigeon migration happens — a typo won't be caught at compile time, only at runtime as a `MissingPluginException`. Keep channel names and method names in one documented place until migration.