import Foundation

enum ReunionState: String, CaseIterable, Identifiable {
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

enum RSVPStatus: String, CaseIterable, Identifiable {
    case going = "Going"
    case maybe = "Maybe"
    case cannotMakeIt = "Can't make it"

    var id: String { rawValue }
}

enum AvatarTone: String {
    case crimson
    case gold
    case navy
    case mist
    case rose
}

struct Person: Identifiable {
    let id: String
    let preferredName: String
    let branch: String
    let relationshipHint: String
    let attendanceYears: [Int]
    let avatarTone: AvatarTone
    let isChild: Bool
}

struct Reunion: Identifiable {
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

struct ScheduleItem: Identifiable {
    let id: String
    let day: String
    let time: String
    let title: String
    let location: String
    let note: String
}

struct MediaItem: Identifiable {
    let id: String
    let title: String
    let caption: String
    let type: String
    let eventTag: String
    let uploadedBy: String
    let tone: AvatarTone
}

struct Memory: Identifiable {
    let id: String
    let title: String
    let body: String
    let author: String
}

struct Poll: Identifiable {
    let id: String
    let question: String
    let deadline: String
    let options: [String]
    let leadingOption: String
}

struct Announcement: Identifiable {
    let id: String
    let title: String
    let body: String
    let isPinned: Bool
}

struct SignUp: Identifiable {
    let id: String
    let title: String
    let claimed: Int
    let needed: Int
    let note: String
}
