import SwiftData
import SwiftUI

struct HomeView: View {
    let reunion: Reunion
    @Binding var isCurrentUserHost: Bool

    @Environment(\.modelContext) private var modelContext
    @State private var showingRSVP = false
    @State private var showingDashboard = false
    @State private var savedRSVPStatus: RSVPStatus?

    init(reunion: Reunion, isCurrentUserHost: Binding<Bool> = .constant(false)) {
        self.reunion = reunion
        _isCurrentUserHost = isCurrentUserHost
    }

    var body: some View {
        ScrollView {
            VStack(spacing: CrestSpacing.lg) {
                hero
                quickStats
                planningActions
                latestAnnouncement
                familyMemories
                memoryStrip
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Home")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    isCurrentUserHost.toggle()
                } label: {
                    Label(isCurrentUserHost ? "Host mode" : "Attendee mode", systemImage: isCurrentUserHost ? "person.badge.key.fill" : "person.fill")
                }
            }

            if isCurrentUserHost {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingDashboard = true
                    } label: {
                        Label("Host Dashboard", systemImage: "slider.horizontal.3")
                    }
                }
            }
        }
        .sheet(isPresented: $showingRSVP) {
            NavigationStack {
                RSVPView(reunion: reunion, savedStatus: $savedRSVPStatus)
            }
        }
        .sheet(isPresented: $showingDashboard) {
            NavigationStack {
                HostDashboardView(reunion: reunion)
            }
        }
        .onAppear(perform: loadPersistedRSVPStatus)
        .onChange(of: reunion.id) { _, _ in
            loadPersistedRSVPStatus()
        }
    }

    private func loadPersistedRSVPStatus() {
        savedRSVPStatus = ReunionPersistence.rsvp(for: reunion.id, in: modelContext)?.status
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            CoverPlaceholder(label: reunion.coverLabel)

            VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                HStack {
                    StatusPill(text: reunion.state.title, color: .crestGold)
                    StatusPill(
                        text: isCurrentUserHost ? "Host tools enabled" : "Attendee view",
                        color: isCurrentUserHost ? .crestRose : .crestMist,
                        foreground: isCurrentUserHost ? .crestCrimson : .crestNavy
                    )
                }

                Text(reunion.title)
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.crestInk)

                Label(reunion.dateRange, systemImage: "calendar")
                    .font(.headline)
                    .foregroundStyle(.crestNavy)

                Label(reunion.location, systemImage: "mappin.and.ellipse")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: -10) {
                    ForEach(reunion.hosts) { host in
                        AvatarView(person: host, size: 44)
                    }

                    VStack(alignment: .leading) {
                        Text("Hosted by")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(reunion.hosts.map(\.preferredName).joined(separator: " and "))
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.crestInk)
                    }
                    .padding(.leading, CrestSpacing.md)
                }
            }
            .padding(.horizontal, CrestSpacing.xs)
        }
        .crestCard()
    }

    private var quickStats: some View {
        HStack(spacing: CrestSpacing.sm) {
            StatCard(value: "\(reunion.attendees.count)", label: "invited profiles", systemImage: "person.3.fill")
            StatCard(value: "\(reunion.hosts.count)", label: "current hosts", systemImage: "person.crop.circle.badge.checkmark")
            StatCard(value: "\(reunion.media.count)", label: "album items", systemImage: "photo.stack")
        }
    }

    private var planningActions: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Planning center")

            VStack(spacing: CrestSpacing.sm) {
                Button {
                    showingRSVP = true
                } label: {
                    HStack(alignment: .center, spacing: CrestSpacing.md) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(rsvpTitle)
                                .font(.headline)
                                .lineLimit(1)
                                .minimumScaleFactor(0.9)
                            Text(rsvpSubtitle)
                                .font(.caption)
                                .lineLimit(2)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.bold))
                            .imageScale(.small)
                    }
                }
                .buttonStyle(PrimaryCrestButtonStyle())

                ForEach(reunion.polls) { poll in
                    NavigationLink {
                        PollDetailView(poll: poll)
                    } label: {
                        HStack(alignment: .top, spacing: CrestSpacing.md) {
                            Image(systemName: "chart.bar.fill")
                                .foregroundStyle(.crestGold)
                                .frame(width: 28)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(poll.question)
                                    .font(.headline)
                                    .foregroundStyle(.crestInk)
                                Text("\(poll.deadline) - Leading: \(poll.leadingOption)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(.secondary)
                        }
                        .crestInset(.mist)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .crestCard()
    }

    private var rsvpTitle: String {
        guard let savedRSVPStatus else {
            return "Are you coming this year?"
        }

        switch savedRSVPStatus {
        case .going:
            return "You're going"
        case .maybe:
            return "You're marked maybe"
        case .cannotMakeIt:
            return "You can't make it"
        }
    }

    private var rsvpSubtitle: String {
        guard savedRSVPStatus != nil else {
            return "RSVP for your household, lodging, and dietary needs."
        }

        return "Update your household, lodging, dietary, or accessibility details."
    }

    private var latestAnnouncement: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Pinned announcement")

            if let announcement = reunion.announcements.first(where: \.isPinned) {
                NavigationLink {
                    AnnouncementDetailView(announcement: announcement)
                } label: {
                    HStack(alignment: .top, spacing: CrestSpacing.md) {
                        Image(systemName: "megaphone.fill")
                            .font(.title2)
                            .foregroundStyle(.crestCrimson)

                        VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                            Text(announcement.title)
                                .font(.headline)
                                .foregroundStyle(.crestInk)
                            Text(announcement.body)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.secondary)
                    }
                }
                .buttonStyle(.plain)
            } else {
                Label("No pinned updates right now. Check back closer to reunion weekend.", systemImage: "bell")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .crestInset(.white)
            }
        }
        .crestCard()
    }

    private var familyMemories: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Family memories")

            ForEach(reunion.memories) { memory in
                NavigationLink {
                    MemoryDetailView(memory: memory)
                } label: {
                    VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                        Text(memory.title)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Text(memory.body)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                        Text("From \(memory.author)")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.crestCrimson)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .crestInset(.white)
                }
                .buttonStyle(.plain)
            }
        }
        .crestCard()
    }

    private var memoryStrip: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Recent album uploads")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: CrestSpacing.md) {
                    ForEach(reunion.media) { item in
                        NavigationLink {
                            MediaDetailView(item: item)
                        } label: {
                            MediaTile(item: item)
                                .frame(width: 210)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(reunion: MockData.currentReunion)
    }
}
