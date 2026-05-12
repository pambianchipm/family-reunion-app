import SwiftUI

enum ReunionTab: String, CaseIterable {
    case home = "Home"
    case schedule = "Schedule"
    case album = "Album"
    case family = "Family"
    case history = "History"

    var systemImage: String {
        switch self {
        case .home:
            "house.fill"
        case .schedule:
            "calendar"
        case .album:
            "photo.stack.fill"
        case .family:
            "person.3.fill"
        case .history:
            "book.closed.fill"
        }
    }
}

struct ContentView: View {
    private let reunion = MockData.currentReunion

    var body: some View {
        TabView {
            NavigationStack {
                HomeView(reunion: reunion)
            }
            .tabItem { Label(ReunionTab.home.rawValue, systemImage: ReunionTab.home.systemImage) }

            NavigationStack {
                ScheduleView(reunion: reunion)
            }
            .tabItem { Label(ReunionTab.schedule.rawValue, systemImage: ReunionTab.schedule.systemImage) }

            NavigationStack {
                AlbumView(reunion: reunion)
            }
            .tabItem { Label(ReunionTab.album.rawValue, systemImage: ReunionTab.album.systemImage) }

            NavigationStack {
                FamilyView(people: MockData.people)
            }
            .tabItem { Label(ReunionTab.family.rawValue, systemImage: ReunionTab.family.systemImage) }

            NavigationStack {
                HistoryView(reunions: MockData.history)
            }
            .tabItem { Label(ReunionTab.history.rawValue, systemImage: ReunionTab.history.systemImage) }
        }
        .tint(.crestCrimson)
    }
}

#Preview {
    ContentView()
}
