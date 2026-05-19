import SwiftUI
import UIKit

private enum DashboardSection: String, CaseIterable, Identifiable {
    case overview = "Overview"
    case invites = "Invites"
    case rsvps = "RSVPs"
    case planning = "Planning"
    case archive = "Archive"

    var id: String { rawValue }
}

struct HostDashboardView: View {
    let reunion: Reunion

    @Environment(\.dismiss) private var dismiss
    @Environment(\.createDemoReunion) private var createDemoReunion
    @Environment(\.publishDemoReunion) private var publishDemoReunion
    @State private var selectedSection: DashboardSection = .overview
    @State private var showingNewReunion = false
    @State private var selectedTask: DashboardDemoTask?
    @State private var copiedInvite = false
    @State private var showingArchivePublish = false
    @State private var completedTaskTitles: Set<String> = []
    @State private var localAnnouncements: [Announcement]
    @State private var localPolls: [Poll]
    @State private var localSchedule: [ScheduleItem]
    @State private var localSignUps: [SignUp]
    @State private var showingAnnouncementComposer = false
    @State private var showingPollComposer = false
    @State private var showingScheduleComposer = false

    init(reunion: Reunion) {
        self.reunion = reunion
        _localAnnouncements = State(initialValue: reunion.announcements)
        _localPolls = State(initialValue: reunion.polls)
        _localSchedule = State(initialValue: reunion.schedule)
        _localSignUps = State(initialValue: reunion.signUps)
    }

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
                NewReunionWizardView(previousReunion: reunion) { newReunion in
                    createDemoReunion(newReunion)
                }
            }
        }
        .sheet(item: $selectedTask) { task in
            NavigationStack {
                DashboardTaskDetailView(task: task) {
                    completedTaskTitles.insert(task.title)
                }
            }
        }
        .sheet(isPresented: $showingArchivePublish) {
            NavigationStack {
                ArchivePublishView(reunion: reunion) {
                    publishDemoReunion(reunion)
                }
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
        case .rsvps:
            HostRSVPBoardView(attendees: reunion.attendees)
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
                StatCard(value: "\(rsvpCount(.going))", label: "going", systemImage: "checkmark.circle.fill")
                StatCard(value: "\(rsvpCount(.maybe))", label: "maybe", systemImage: "questionmark.circle.fill")
            }

            HStack(spacing: CrestSpacing.sm) {
                StatCard(value: "\(noResponseCount)", label: "no response", systemImage: "envelope.badge")
                StatCard(value: "\(volunteerCount)", label: "volunteers", systemImage: "hands.sparkles.fill")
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
                UIPasteboard.general.string = "https://family.example/join/CHASE-\(reunion.year)"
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
            announcementsManager
            pollsManager
            scheduleManager
            signUpsManager
        }
    }

    private var announcementsManager: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Announcements", actionTitle: "New") {
                showingAnnouncementComposer = true
            }

            ForEach(localAnnouncements) { announcement in
                VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                    HStack {
                        Text(announcement.title)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Spacer()
                        if announcement.isPinned {
                            StatusPill(text: "Pinned", color: .crestGold)
                        }
                    }

                    Text(announcement.body)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Button {
                        togglePinned(announcement)
                    } label: {
                        Label(announcement.isPinned ? "Unpin from Home" : "Pin to Home", systemImage: announcement.isPinned ? "pin.slash.fill" : "pin.fill")
                    }
                    .buttonStyle(SecondaryCrestButtonStyle())
                }
                .crestInset(.white)
            }
        }
        .crestCard()
        .sheet(isPresented: $showingAnnouncementComposer) {
            NavigationStack {
                AnnouncementComposerView { announcement in
                    localAnnouncements.insert(announcement, at: 0)
                    showingAnnouncementComposer = false
                }
            }
        }
    }

    private var pollsManager: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Polls", actionTitle: "New") {
                showingPollComposer = true
            }

            ForEach(localPolls) { poll in
                VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                    HStack {
                        Text(poll.question)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Spacer()
                        StatusPill(text: poll.leadingOption, color: .crestGold)
                    }

                    ForEach(poll.options, id: \.self) { option in
                        HStack {
                            Text(option)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Spacer()
                            Text("\(poll.results[option] ?? 0)")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(.crestNavy)
                        }
                    }
                }
                .crestInset(.mist)
            }
        }
        .crestCard()
        .sheet(isPresented: $showingPollComposer) {
            NavigationStack {
                PollComposerView { poll in
                    localPolls.insert(poll, at: 0)
                    showingPollComposer = false
                }
            }
        }
    }

    private var scheduleManager: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Schedule editor", actionTitle: "Add") {
                showingScheduleComposer = true
            }

            ForEach(localSchedule) { item in
                HStack(alignment: .top, spacing: CrestSpacing.md) {
                    VStack(spacing: 2) {
                        Text(item.day)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.crestCrimson)
                        Text(item.time)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .frame(width: 72)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.title)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Text(item.location)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()
                }
                .crestInset(.white)
            }
        }
        .crestCard()
        .sheet(isPresented: $showingScheduleComposer) {
            NavigationStack {
                ScheduleComposerView { item in
                    localSchedule.append(item)
                    showingScheduleComposer = false
                }
            }
        }
    }

    private var signUpsManager: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Sign-up management")

            ForEach(localSignUps) { signUp in
                VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                    HStack {
                        Text(signUp.title)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Spacer()
                        Text("\(signUp.claimed)/\(signUp.needed)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.crestCrimson)
                    }

                    ProgressView(value: Double(signUp.claimed), total: Double(signUp.needed))
                        .tint(.crestGold)

                    Text(signUp.note)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    if !signUp.participants.isEmpty {
                        FlowTagRow(items: signUp.participants)
                    }

                    Button {
                        addDemoParticipant(to: signUp)
                    } label: {
                        Label("Add Demo Participant", systemImage: "person.badge.plus.fill")
                    }
                    .buttonStyle(PrimaryCrestButtonStyle())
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
        let isTaskComplete = isComplete || completedTaskTitles.contains(title)

        return Button {
            selectedTask = DashboardDemoTask(title: title, detail: detail, isComplete: isTaskComplete)
        } label: {
            DashboardChecklistRow(title: title, isComplete: isTaskComplete)
        }
        .buttonStyle(.plain)
    }

    private func rsvpStatus(for index: Int) -> RSVPStatus? {
        switch index % 5 {
        case 0, 1:
            .going
        case 2:
            .maybe
        case 3:
            .cannotMakeIt
        default:
            nil
        }
    }

    private func rsvpCount(_ status: RSVPStatus) -> Int {
        reunion.attendees.indices.filter { rsvpStatus(for: $0) == status }.count
    }

    private var noResponseCount: Int {
        reunion.attendees.indices.filter { rsvpStatus(for: $0) == nil }.count
    }

    private var volunteerCount: Int {
        max(2, reunion.attendees.count / 3)
    }

    private func togglePinned(_ announcement: Announcement) {
        localAnnouncements = localAnnouncements.map { item in
            guard item.id == announcement.id else { return item }
            return Announcement(
                id: item.id,
                title: item.title,
                body: item.body,
                isPinned: !item.isPinned,
                postedBy: item.postedBy,
                postedDate: item.postedDate,
                audience: item.audience
            )
        }
    }

    private func addDemoParticipant(to signUp: SignUp) {
        guard let index = localSignUps.firstIndex(where: { $0.id == signUp.id }) else { return }
        let participant = "Demo helper \(signUp.participants.count + 1)"
        localSignUps[index] = SignUp(
            id: signUp.id,
            title: signUp.title,
            claimed: min(signUp.claimed + 1, signUp.needed),
            needed: signUp.needed,
            note: signUp.note,
            participants: signUp.participants + [participant]
        )
    }
}

private struct DashboardDemoTask: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
    let isComplete: Bool
}

private enum HostRSVPFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case going = "Going"
    case maybe = "Maybe"
    case notGoing = "Can't"
    case noResponse = "No response"

    var id: String { rawValue }
}

private struct HostRSVPBoardView: View {
    let attendees: [Person]

    @State private var filter: HostRSVPFilter = .all

    private var visibleAttendees: [(Int, Person)] {
        Array(attendees.enumerated()).filter { index, _ in
            switch filter {
            case .all:
                true
            case .going:
                status(for: index) == .going
            case .maybe:
                status(for: index) == .maybe
            case .notGoing:
                status(for: index) == .cannotMakeIt
            case .noResponse:
                status(for: index) == nil
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "RSVP board")

            Picker("RSVP filter", selection: $filter) {
                ForEach(HostRSVPFilter.allCases) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }
            .pickerStyle(.segmented)

            ForEach(visibleAttendees, id: \.1.id) { index, person in
                let personStatus = status(for: index)

                VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                    HStack(spacing: CrestSpacing.md) {
                        AvatarView(person: person, size: 44)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(person.preferredName)
                                .font(.headline)
                                .foregroundStyle(.crestInk)
                            Text(person.branch)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        rsvpPill(for: personStatus)
                    }

                    if let personStatus, personStatus != .cannotMakeIt {
                        Label(needsCopy(for: index), systemImage: "list.clipboard.fill")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    } else if personStatus == nil {
                        Label("Needs a reminder from the host team.", systemImage: "envelope.badge.fill")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .crestInset(.white)
            }
        }
        .crestCard()
    }

    private func status(for index: Int) -> RSVPStatus? {
        switch index % 5 {
        case 0, 1:
            .going
        case 2:
            .maybe
        case 3:
            .cannotMakeIt
        default:
            nil
        }
    }

    private func needsCopy(for index: Int) -> String {
        switch index % 3 {
        case 0:
            "Needs lodging, vegetarian meal noted."
        case 1:
            "Day visit only, can help with photos."
        default:
            "Cabin requested, no dietary needs."
        }
    }

    private func rsvpPill(for status: RSVPStatus?) -> some View {
        switch status {
        case .going:
            StatusPill(text: "Going", color: .crestGold)
        case .maybe:
            StatusPill(text: "Maybe", color: .crestRose, foreground: .crestCrimson)
        case .cannotMakeIt:
            StatusPill(text: "Can't", color: .crestMist, foreground: .crestNavy)
        case nil:
            StatusPill(text: "No response", color: .crestMist, foreground: .crestNavy)
        }
    }
}

private struct AnnouncementComposerView: View {
    var onSave: (Announcement) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var title = "Packing reminder"
    @State private var message = "Bring lawn chairs, sunscreen, and a reusable water bottle for Saturday."
    @State private var isPinned = true

    var body: some View {
        composerShell(title: "New announcement") {
            TextField("Title", text: $title)
                .crestFieldChrome()
            TextField("Message", text: $message, axis: .vertical)
                .crestFieldChrome()
            Toggle("Pin on Home", isOn: $isPinned)
                .tint(.crestCrimson)
        } save: {
            onSave(
                Announcement(
                    id: "announcement-\(UUID().uuidString)",
                    title: title,
                    body: message,
                    isPinned: isPinned,
                    postedBy: "Host team",
                    postedDate: "Demo now",
                    audience: "All attendees"
                )
            )
        }
    }

    private func composerShell<Content: View>(title: String, @ViewBuilder content: () -> Content, save: @escaping () -> Void) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                Text(title)
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.crestInk)
                    .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    content()
                }
                .crestCard()

                Button(action: save) {
                    Text("Save")
                }
                .buttonStyle(PrimaryCrestButtonStyle())
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}

private struct PollComposerView: View {
    var onSave: (Poll) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var question = "Which group activity should we add?"
    @State private var options = "Boat ride, Trivia night, Family walk"
    @State private var deadline = "Closes July 1"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                Text("New poll")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.crestInk)
                    .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    TextField("Question", text: $question)
                        .crestFieldChrome()
                    TextField("Options separated by commas", text: $options, axis: .vertical)
                        .crestFieldChrome()
                    TextField("Deadline", text: $deadline)
                        .crestFieldChrome()
                }
                .crestCard()

                Button {
                    let parsedOptions = options
                        .split(separator: ",")
                        .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                        .filter { !$0.isEmpty }
                    let safeOptions = parsedOptions.isEmpty ? ["Yes", "No"] : parsedOptions
                    onSave(
                        Poll(
                            id: "poll-\(UUID().uuidString)",
                            question: question,
                            deadline: deadline,
                            options: safeOptions,
                            leadingOption: safeOptions.first ?? "Yes",
                            results: Dictionary(uniqueKeysWithValues: safeOptions.map { ($0, 0) })
                        )
                    )
                } label: {
                    Text("Create Poll")
                }
                .buttonStyle(PrimaryCrestButtonStyle())
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}

private struct ScheduleComposerView: View {
    var onSave: (ScheduleItem) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var day = "Saturday"
    @State private var time = "3:00 PM"
    @State private var title = "Family trivia"
    @State private var location = "Pavilion"
    @State private var note = "Bring one fun fact about your branch."

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                Text("Add schedule item")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.crestInk)
                    .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    TextField("Day", text: $day)
                        .crestFieldChrome()
                    TextField("Time", text: $time)
                        .crestFieldChrome()
                    TextField("Title", text: $title)
                        .crestFieldChrome()
                    TextField("Location", text: $location)
                        .crestFieldChrome()
                    TextField("Note", text: $note, axis: .vertical)
                        .crestFieldChrome()
                }
                .crestCard()

                Button {
                    onSave(
                        ScheduleItem(
                            id: "schedule-\(UUID().uuidString)",
                            day: day,
                            time: time,
                            title: title,
                            location: location,
                            note: note,
                            detail: "This schedule item was added in host demo mode.",
                            packingNote: "The host will confirm what attendees should bring."
                        )
                    )
                } label: {
                    Text("Add Item")
                }
                .buttonStyle(PrimaryCrestButtonStyle())
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}

private struct DashboardTaskDetailView: View {
    let task: DashboardDemoTask
    var onComplete: () -> Void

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
                    onComplete()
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
    var onPublish: () -> Void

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
                    onPublish()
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
