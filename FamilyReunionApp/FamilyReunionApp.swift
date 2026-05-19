import SwiftData
import SwiftUI

@main
struct FamilyReunionApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [StoredReunion.self, StoredRSVP.self, AppSession.self])
    }
}
