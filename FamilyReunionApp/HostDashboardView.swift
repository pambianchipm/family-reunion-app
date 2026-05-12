import SwiftUI

private enum DashboardSection: String, CaseIterable, Identifiable {
    case overview = "Overview"
    case invites = "Invites"
    case planning = "Planning"
    case archive = "Archive"

    var id: String { rawValue }
}

struct HostDashboardView: View {
    let reunion: Reunion

    @Environment(\.dismiss) private var dismiss
    @State private var selectedSection: DashboardSection = .overview
    @State private var showingNewReunion = false
    @State private var selectedTask: DashboardDemoTask?
    @State private var copiedInvite = false
    @State private var claimedSignUpIDs: Set<String> = []
    @State private var showingArchivePublish = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                header

                Picker("Dashboard section", selection: $selectedSection) {
                    ForEach(DashboardSection.allCases) { section in
                        Text(section.rawValue).tag(section)
                    }
                }
                .pickerStyle(.segmented)

                content

                Button {
                    showingNewReunion = true
                } label: {
                    Label("Start + New Reunion wizard", systemImage: "plus.circle.fill")
                }
                .buttonStyle(PrimaryCrestButtonStyle())
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Host Dashboard")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
        .sheet(isPresented: $showingNewReunion) {
            NavigationStack {
                NewReunionWizardView(previousReunion: reunion)
            }
        }
        .sheet(item: $selectedTask) { task in
            NavigationStack {
                DashboardTaskDetailView(task: task)
            }
        }
        .sheet(isPresented: $showingArchivePublish) {
            NavigationStack {
                ArchivePublishView(reunion: reunion)
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch selectedSection {
        case .overview:
            overview
        case .invites:
            invites
        case .planning:
            planning
        case .archive:
            archive
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            StatusPill(text: "Host of the Year", color: .crestRose, foreground: .crestCrimson)

            Text(reunion.title)
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Text("Manage invites, RSVPs, schedule, announcements, and the year-to-year archive handoff.")
                .foregroundStyle(.secondary)
        }
        .crestCard()
    }

    private var overview: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Planning checklist")

            checklistButton(title: "Send invite QR", detail: "Share the invite code and QR with households that have not joined yet.", isComplete: true)
            checklistButton(title: "Collect RSVPs", detail: "Review pending households and nudge anyone missing lodging or dietary details.", isComplete: false)
            checklistButton(title: "Finalize cabin assignments", detail: "Assign cabins after RSVP counts and accessibility notes are confirmed.", isComplete: false)
            checklistButton(title: "Pick archive cover photo", detail: "Choose a strong hero photo before publishing the year scrapbook.", isComplete: false)

            HStack(spacing: CrestSpacing.sm) {
                StatCard(value: "18", label: "going", systemImage: "checkmark.circle.fill")
                StatCard(value: "9", label: "maybe", systemImage: "questionmark.circle.fill")
            }
        }
        .crestCard()
    }

    private var invites: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Invite QR")

            QRPreviewCard(code: "CHASE-\(reunion.year)", height: 180, iconSize: 72)

            Label("Share this QR or invite link with family members.", systemImage: "square.and.arrow.up")
                .foregroundStyle(.secondary)
                .crestInset(.white)

            Button {
                copiedInvite = true
            } label: {
                Label(copiedInvite ? "Invite Link Copied" : "Copy Invite Link", systemImage: "doc.on.doc.fill")
            }
            .buttonStyle(PrimaryCrestButtonStyle())

            if copiedInvite {
                DemoSuccessBanner(message: "Invite link copied in demo mode.")
            }
        }
        .crestCard()
    }

    private var planning: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Active planning")

            ForEach(reunion.signUps) { signUp in
                VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                    HStack {
                        Text(signUp.title)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Spacer()
                        Text("\(claimedCount(for: signUp))/\(signUp.needed)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.crestCrimson)
                    }

                    ProgressView(value: Double(claimedCount(for: signUp)), total: Double(signUp.needed))
                        .tint(.crestGold)

                    Text(signUp.note)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    if !signUp.participants.isEmpty {
                        FlowTagRow(items: signUp.participants + (claimedSignUpIDs.contains(signUp.id) ? ["You"] : []))
                    }

                    Button {
                        claimedSignUpIDs.insert(signUp.id)
                    } label: {
                        Label(claimedSignUpIDs.contains(signUp.id) ? "Claimed" : "Claim a Spot", systemImage: "hand.raised.fill")
                    }
                    .buttonStyle(PrimaryCrestButtonStyle())
                    .disabled(claimedSignUpIDs.contains(signUp.id))
                }
                .crestInset(.mist)
            }
        }
        .crestCard()
    }

    private var archive: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Archive handoff")

            checklistButton(title: "Confirm final attendee list", detail: "Review the final checked-in attendees before locking the scrapbook.", isComplete: false)
            checklistButton(title: "Choose 240px hero cover photo", detail: "Select the cover image shown on the history timeline.", isComplete: false)
            checklistButton(title: "Add numbered notable moments", detail: "These appear as the year recap inside the scrapbook page.", isComplete: true)

            Text("After publishing, the outgoing host or matriarch can start the next reunion wizard.")
                .font(.caption)
                .foregroundStyle(.secondary)

            Button {
                showingArchivePublish = true
            } label: {
                Label("Preview Publish Scrapbook", systemImage: "book.closed.fill")
            }
            .buttonStyle(PrimaryCrestButtonStyle())
        }
        .crestCard()
    }

    private func checklistButton(title: String, detail: String, isComplete: Bool) -> some View {
        Button {
            selectedTask = DashboardDemoTask(title: title, detail: detail, isComplete: isComplete)
        } label: {
            DashboardChecklistRow(title: title, isComplete: isComplete)
        }
        .buttonStyle(.plain)
    }

    private func claimedCount(for signUp: SignUp) -> Int {
        signUp.claimed + (claimedSignUpIDs.contains(signUp.id) ? 1 : 0)
    }
}

private struct DashboardDemoTask: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
    let isComplete: Bool
}

private struct DashboardTaskDetailView: View {
    let task: DashboardDemoTask

    @Environment(\.dismiss) private var dismiss
    @State private var markedComplete = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: task.isComplete || markedComplete ? "Complete" : "In progress", color: task.isComplete || markedComplete ? .crestGold : .crestRose)

                    Text(task.title)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text(task.detail)
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                Button {
                    markedComplete = true
                } label: {
                    Label(markedComplete ? "Marked Complete" : "Mark Complete", systemImage: "checkmark.circle.fill")
                }
                .buttonStyle(PrimaryCrestButtonStyle())

                if markedComplete {
                    DemoSuccessBanner(message: "Task completion is simulated for this demo.")
                }
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Task")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

private struct ArchivePublishView: View {
    let reunion: Reunion

    @Environment(\.dismiss) private var dismiss
    @State private var didPublish = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: "\(reunion.year) archive", color: .crestGold)

                    Text("Publish year scrapbook")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text("This demo locks the attendee count, cover photo, notable moments, and family memories into the History tab.")
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SummaryLine(label: "Attendees", value: "\(reunion.attendees.count)")
                    SummaryLine(label: "Media", value: "\(reunion.media.count)")
                    SummaryLine(label: "Memories", value: "\(reunion.memories.count)")
                    SummaryLine(label: "Moments", value: "\(reunion.notableMoments.count)")
                }
                .crestCard()

                Button {
                    didPublish = true
                } label: {
                    Label(didPublish ? "Scrapbook Published" : "Publish Demo Scrapbook", systemImage: "book.closed.fill")
                }
                .buttonStyle(PrimaryCrestButtonStyle())

                if didPublish {
                    DemoSuccessBanner(message: "Archive publish completed in demo mode.")
                }
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Publish")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

private struct SummaryLine: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.headline)
                .foregroundStyle(.crestInk)
        }
        .crestInset(.white)
    }
}

private struct DashboardChecklistRow: View {
    let title: String
    let isComplete: Bool

    var body: some View {
        HStack {
            Image(systemName: isComplete ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(isComplete ? .crestCrimson : .secondary)
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.crestInk)
            Spacer()
        }
        .crestInset(.white)
    }
}

#Preview {
    NavigationStack {
        HostDashboardView(reunion: MockData.currentReunion)
    }
}
