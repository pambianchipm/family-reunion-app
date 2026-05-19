import SwiftData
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
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \StoredReunion.year, order: .reverse) private var storedReunions: [StoredReunion]
    @Query private var sessions: [AppSession]

    private var session: AppSession {
        sessions.first ?? AppSession(activeReunionID: MockData.currentReunion.id)
    }

    private var activeReunion: Reunion {
        ReunionPersistence.activeReunion(in: modelContext, stored: storedReunions)
    }

    private var history: [Reunion] {
        ReunionPersistence.historyReunions(from: storedReunions)
    }

    private var hostModeBinding: Binding<Bool> {
        Binding(
            get: { session.isHostMode },
            set: { ReunionPersistence.setHostMode($0, in: modelContext) }
        )
    }

    var body: some View {
        TabView {
            NavigationStack {
                HomeView(reunion: activeReunion, isCurrentUserHost: hostModeBinding)
            }
            .tabItem { Label(ReunionTab.home.rawValue, systemImage: ReunionTab.home.systemImage) }

            NavigationStack {
                ScheduleView(reunion: activeReunion)
            }
            .tabItem { Label(ReunionTab.schedule.rawValue, systemImage: ReunionTab.schedule.systemImage) }

            NavigationStack {
                AlbumView(reunion: activeReunion)
            }
            .tabItem { Label(ReunionTab.album.rawValue, systemImage: ReunionTab.album.systemImage) }

            NavigationStack {
                FamilyView(people: MockData.people)
            }
            .tabItem { Label(ReunionTab.family.rawValue, systemImage: ReunionTab.family.systemImage) }

            NavigationStack {
                HistoryView(reunions: history)
            }
            .tabItem { Label(ReunionTab.history.rawValue, systemImage: ReunionTab.history.systemImage) }
        }
        .tint(.crestCrimson)
        .onAppear {
            ReunionPersistence.seedIfNeeded(in: modelContext)
        }
        .environment(\.createDemoReunion) { reunion in
            ReunionPersistence.activateReunion(reunion, hostMode: true, in: modelContext)
        }
        .environment(\.publishDemoReunion) { reunion in
            ReunionPersistence.publishToHistory(reunion, in: modelContext)
        }
    }
}

private struct CreateDemoReunionKey: EnvironmentKey {
    static let defaultValue: (Reunion) -> Void = { _ in }
}

private struct PublishDemoReunionKey: EnvironmentKey {
    static let defaultValue: (Reunion) -> Void = { _ in }
}

extension EnvironmentValues {
    var createDemoReunion: (Reunion) -> Void {
        get { self[CreateDemoReunionKey.self] }
        set { self[CreateDemoReunionKey.self] = newValue }
    }

    var publishDemoReunion: (Reunion) -> Void {
        get { self[PublishDemoReunionKey.self] }
        set { self[PublishDemoReunionKey.self] = newValue }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [StoredReunion.self, StoredRSVP.self, AppSession.self], inMemory: true)
}
