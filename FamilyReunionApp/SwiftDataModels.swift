import Foundation
import SwiftData

@Model
final class StoredReunion {
    @Attribute(.unique) var reunionID: String
    var year: Int
    var stateRaw: String
    var isActive: Bool
    var snapshotData: Data
    var historySnapshotData: Data?

    init(reunion: Reunion, isActive: Bool) throws {
        reunionID = reunion.id
        year = reunion.year
        stateRaw = reunion.state.rawValue
        self.isActive = isActive
        snapshotData = try ReunionPersistence.encoder.encode(reunion)
    }

    func reunion() -> Reunion? {
        try? ReunionPersistence.decoder.decode(Reunion.self, from: snapshotData)
    }

    func historyReunion() -> Reunion? {
        guard let historySnapshotData else { return nil }
        return try? ReunionPersistence.decoder.decode(Reunion.self, from: historySnapshotData)
    }

    func update(from reunion: Reunion, isActive: Bool) throws {
        reunionID = reunion.id
        year = reunion.year
        stateRaw = reunion.state.rawValue
        self.isActive = isActive
        snapshotData = try ReunionPersistence.encoder.encode(reunion)
    }
}

@Model
final class StoredRSVP {
    @Attribute(.unique) var reunionID: String
    var statusRaw: String
    var adults: Int
    var children: Int
    var needsLodging: Bool
    var dietaryNeeds: String
    var accessibilityNeeds: String
    var volunteerForPhotos: Bool
    var updatedAt: Date

    init(
        reunionID: String,
        status: RSVPStatus,
        adults: Int,
        children: Int,
        needsLodging: Bool,
        dietaryNeeds: String,
        accessibilityNeeds: String,
        volunteerForPhotos: Bool
    ) {
        self.reunionID = reunionID
        statusRaw = status.rawValue
        self.adults = adults
        self.children = children
        self.needsLodging = needsLodging
        self.dietaryNeeds = dietaryNeeds
        self.accessibilityNeeds = accessibilityNeeds
        self.volunteerForPhotos = volunteerForPhotos
        updatedAt = .now
    }

    var status: RSVPStatus? {
        RSVPStatus(rawValue: statusRaw)
    }
}

@Model
final class AppSession {
    @Attribute(.unique) var sessionID: String
    var activeReunionID: String
    var isHostMode: Bool

    init(activeReunionID: String, isHostMode: Bool = false) {
        sessionID = "main"
        self.activeReunionID = activeReunionID
        self.isHostMode = isHostMode
    }
}
