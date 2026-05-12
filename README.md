# Family Reunion App

Design materials for a private iOS app that helps the Chase family plan reunions, share photos and videos, track attendance, preserve family history, and create year-by-year scrapbook archives.

## Design spec

- [Chase Family Reunion iOS App Design](docs/family-reunion-ios-design.md)

The design covers the crest-inspired color palette, app information architecture, attendee and host flows, RSVP, albums, family directory/tree, History scrapbook pages, and the "+ New Reunion" wizard.

## SwiftUI prototype

A mock-data iOS prototype is included in `FamilyReunionApp.xcodeproj`.

To run it:

1. Open `FamilyReunionApp.xcodeproj` in Xcode.
2. Select an iPhone simulator.
3. Run the `FamilyReunionApp` scheme.

Prototype coverage:

- Five-tab app shell: Home, Schedule, Album, Family, and History.
- Crest-inspired palette and reusable card/avatar components.
- RSVP flow launched from Home.
- Host Dashboard launched from Home.
- Guided "+ New Reunion" wizard launched from the Host Dashboard.
- History year cards that open full scrapbook pages with cover, hosts, notable moments, attendees, media, and memories.

The prototype uses local mock data only. It does not include authentication, persistence, real media uploads, or a backend yet.
