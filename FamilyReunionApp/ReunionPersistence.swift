import Foundation
import SwiftData

enum ReunionPersistence {
    static let schema = Schema([
        StoredReunion.self,
        StoredRSVP.self,
        AppSession.self
    ])

    static let encoder: JSONEncoder = {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        return encoder
    }()

    static let decoder = JSONDecoder()

    static func seedIfNeeded(in context: ModelContext) {
        let reunionDescriptor = FetchDescriptor<StoredReunion>()
        guard (try? context.fetchCount(reunionDescriptor)) == 0 else {
            return
        }

        guard let active = try? StoredReunion(reunion: MockData.currentReunion, isActive: true) else {
            return
        }
        context.insert(active)

        for reunion in MockData.history {
            guard let stored = try? StoredReunion(reunion: reunion, isActive: false) else {
                continue
            }
            stored.historySnapshotData = try? encoder.encode(reunion)
            context.insert(stored)
        }

        context.insert(AppSession(activeReunionID: MockData.currentReunion.id))
        try? context.save()
    }

    static func session(in context: ModelContext) -> AppSession {
        let descriptor = FetchDescriptor<AppSession>()
        if let existing = try? context.fetch(descriptor).first {
            return existing
        }
        let session = AppSession(activeReunionID: MockData.currentReunion.id)
        context.insert(session)
        try? context.save()
        return session
    }

    static func activeReunion(in context: ModelContext, stored: [StoredReunion]) -> Reunion {
        let session = session(in: context)
        if let match = stored.first(where: { $0.reunionID == session.activeReunionID })?.reunion() {
            return match
        }
        if let active = stored.first(where: \.isActive)?.reunion() {
            return active
        }
        return MockData.currentReunion
    }

    static func historyReunions(from stored: [StoredReunion]) -> [Reunion] {
        stored
            .compactMap { $0.historyReunion() }
            .sorted { $0.year > $1.year }
    }

    static func upsert(_ reunion: Reunion, isActive: Bool, in context: ModelContext) {
        let id = reunion.id
        var descriptor = FetchDescriptor<StoredReunion>(
            predicate: #Predicate { $0.reunionID == id }
        )
        descriptor.fetchLimit = 1

        if let existing = try? context.fetch(descriptor).first {
            try? existing.update(from: reunion, isActive: isActive)
        } else if let stored = try? StoredReunion(reunion: reunion, isActive: isActive) {
            context.insert(stored)
        }

        if isActive {
            let activeID = reunion.id
            let allDescriptor = FetchDescriptor<StoredReunion>()
            if let all = try? context.fetch(allDescriptor) {
                for item in all where item.reunionID != activeID {
                    item.isActive = false
                }
            }
            session(in: context).activeReunionID = reunion.id
        }

        try? context.save()
    }

    static func setHostMode(_ isHost: Bool, in context: ModelContext) {
        session(in: context).isHostMode = isHost
        try? context.save()
    }

    static func activateReunion(_ reunion: Reunion, hostMode: Bool, in context: ModelContext) {
        upsert(reunion, isActive: true, in: context)
        setHostMode(hostMode, in: context)
    }

    static func publishToHistory(_ reunion: Reunion, in context: ModelContext) {
        let id = reunion.id
        var descriptor = FetchDescriptor<StoredReunion>(
            predicate: #Predicate { $0.reunionID == id }
        )
        descriptor.fetchLimit = 1

        guard let existing = try? context.fetch(descriptor).first else {
            upsert(reunion, isActive: false, in: context)
            if let inserted = try? context.fetch(descriptor).first {
                inserted.historySnapshotData = try? encoder.encode(reunion)
            }
            try? context.save()
            return
        }

        guard existing.historySnapshotData == nil else {
            return
        }

        existing.historySnapshotData = try? encoder.encode(reunion)
        try? context.save()
    }

    static func rsvp(for reunionID: String, in context: ModelContext) -> StoredRSVP? {
        var descriptor = FetchDescriptor<StoredRSVP>(
            predicate: #Predicate { $0.reunionID == reunionID }
        )
        descriptor.fetchLimit = 1
        return try? context.fetch(descriptor).first
    }

    static func saveRSVP(
        reunionID: String,
        status: RSVPStatus,
        adults: Int,
        children: Int,
        needsLodging: Bool,
        dietaryNeeds: String,
        accessibilityNeeds: String,
        volunteerForPhotos: Bool,
        in context: ModelContext
    ) {
        if let existing = rsvp(for: reunionID, in: context) {
            existing.statusRaw = status.rawValue
            existing.adults = adults
            existing.children = children
            existing.needsLodging = needsLodging
            existing.dietaryNeeds = dietaryNeeds
            existing.accessibilityNeeds = accessibilityNeeds
            existing.volunteerForPhotos = volunteerForPhotos
            existing.updatedAt = .now
        } else {
            context.insert(
                StoredRSVP(
                    reunionID: reunionID,
                    status: status,
                    adults: adults,
                    children: children,
                    needsLodging: needsLodging,
                    dietaryNeeds: dietaryNeeds,
                    accessibilityNeeds: accessibilityNeeds,
                    volunteerForPhotos: volunteerForPhotos
                )
            )
        }
        try? context.save()
    }
}
