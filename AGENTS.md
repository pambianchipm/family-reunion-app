# AGENTS.md

## Cursor Cloud specific instructions

### Repository state

This repository is in a **design phase** — it contains only a project README and a design specification document (on the `cursor/family-reunion-ios-design-3137` branch). There is no application code, build system, dependency manifest, test suite, or runnable service yet.

### Target platform

The design spec describes a **SwiftUI iOS app** (Chase Family Reunion App). When implementation begins, the primary toolchain will likely be:

- **Language:** Swift
- **UI framework:** SwiftUI
- **Package manager:** Swift Package Manager (or CocoaPods)
- **IDE:** Xcode (macOS required for iOS builds)

### Cloud agent limitations

- iOS/SwiftUI projects require **macOS + Xcode** to compile and run. Linux-based Cloud Agent VMs cannot build or simulate iOS apps natively.
- Once application code is added, Cloud Agents can still assist with Swift linting (`swiftlint`), code review, documentation, and non-UI logic that doesn't depend on Apple SDKs.
- If a backend API service is added alongside the iOS client, that service can be developed and tested on Linux.

### Key design documents

- `docs/family-reunion-ios-design.md` (on feature branch) — 765-line design spec covering color palette, IA, attendee/host flows, RSVP, albums, family directory/tree, History scrapbook, and the "+ New Reunion" wizard.
