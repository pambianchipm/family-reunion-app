import Foundation

enum ReunionState: String, CaseIterable, Identifiable, Codable {
    case planning
    case live
    case archive

    var id: String { rawValue }

    var title: String {
        switch self {
        case .planning:
            "Planning"
        case .live:
            "Live"
        case .archive:
            "Archive"
        }
    }
}

enum RSVPStatus: String, CaseIterable, Identifiable, Codable {
    case going = "Going"
    case maybe = "Maybe"
    case cannotMakeIt = "Can't make it"

    var id: String { rawValue }
}

enum AvatarTone: String, Codable {
    case crimson
    case gold
    case navy
    case mist
    case rose
}

struct Person: Identifiable, Codable {
    let id: String
    let preferredName: String
    let branch: String
    let relationshipHint: String
    let attendanceYears: [Int]
    let avatarTone: AvatarTone
    let isChild: Bool
    var homeBase: String = "Chicago, IL"
    var demoBio: String = "Loves catching up with cousins and helping preserve family stories."
    var contactNote: String = "Contact details are shared with approved family members only."
}

struct Reunion: Identifiable, Codable {
    let id: String
    let year: Int
    let state: ReunionState
    let title: String
    let dateRange: String
    let location: String
    let venueNotes: String
    let theme: String
    let hosts: [Person]
    let attendees: [Person]
    let coverLabel: String
    let notableMoments: [String]
    let memories: [Memory]
    let media: [MediaItem]
    let schedule: [ScheduleItem]
    let polls: [Poll]
    let announcements: [Announcement]
    let signUps: [SignUp]
}

struct ScheduleItem: Identifiable, Codable {
    let id: String
    let day: String
    let time: String
    let title: String
    let location: String
    let note: String
    var detail: String = "The host team will share final reminders before this activity starts."
    var packingNote: String = "Bring comfortable shoes, water, and anything your household needs."
}

struct MediaItem: Identifiable, Codable {
    let id: String
    let title: String
    let caption: String
    let type: String
    let eventTag: String
    let uploadedBy: String
    let tone: AvatarTone
    var tags: [String] = []
    var reactions: Int = 0
}

struct Memory: Identifiable, Codable {
    let id: String
    let title: String
    let body: String
    let author: String
    var year: Int? = nil
}

struct Poll: Identifiable, Codable {
    let id: String
    let question: String
    let deadline: String
    let options: [String]
    let leadingOption: String
    var results: [String: Int] = [:]
}

struct Announcement: Identifiable, Codable {
    let id: String
    let title: String
    let body: String
    let isPinned: Bool
    var postedBy: String = "Host team"
    var postedDate: String = "Today"
    var audience: String = "All family members"
}

struct SignUp: Identifiable, Codable {
    let id: String
    let title: String
    let claimed: Int
    let needed: Int
    let note: String
    var participants: [String] = []
}
