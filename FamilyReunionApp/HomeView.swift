import SwiftUI

struct HomeView: View {
    let reunion: Reunion

    @State private var showingRSVP = false
    @State private var showingDashboard = false

    var body: some View {
        ScrollView {
            VStack(spacing: CrestSpacing.lg) {
                hero
                quickStats
                planningActions
                latestAnnouncement
                memoryStrip
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Chase Reunion")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingDashboard = true
                } label: {
                    Label("Host Dashboard", systemImage: "slider.horizontal.3")
                }
            }
        }
        .sheet(isPresented: $showingRSVP) {
            NavigationStack {
                RSVPView(reunion: reunion)
            }
        }
        .sheet(isPresented: $showingDashboard) {
            NavigationStack {
                HostDashboardView(reunion: reunion)
            }
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            CoverPlaceholder(label: reunion.coverLabel)

            VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                HStack {
                    StatusPill(text: reunion.state.title, color: .crestGold)
                    StatusPill(text: "Host tools enabled", color: .crestRose, foreground: .crestCrimson)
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
            StatCard(value: "\(reunion.attendees.count)", label: "family profiles", systemImage: "person.3.fill")
            StatCard(value: "42", label: "RSVPs pending", systemImage: "checklist")
            StatCard(value: "\(reunion.media.count)", label: "featured memories", systemImage: "photo.stack")
        }
    }

    private var planningActions: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Planning center")

            VStack(spacing: CrestSpacing.sm) {
                Button {
                    showingRSVP = true
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Are you coming this year?")
                                .font(.headline)
                            Text("RSVP for your household, lodging, and dietary needs.")
                                .font(.caption)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                }
                .buttonStyle(PrimaryCrestButtonStyle())

                ForEach(reunion.polls) { poll in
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
                    }
                    .padding()
                    .background(.crestMist.opacity(0.45))
                    .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
                }
            }
        }
        .crestCard()
    }

    private var latestAnnouncement: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Pinned announcement")

            if let announcement = reunion.announcements.first(where: \.isPinned) {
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
                }
            }
        }
        .crestCard()
    }

    private var memoryStrip: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Memory strip", actionTitle: "Open album") {}

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: CrestSpacing.md) {
                    ForEach(reunion.media) { item in
                        MediaTile(item: item)
                            .frame(width: 210)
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
