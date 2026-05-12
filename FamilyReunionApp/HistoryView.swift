import SwiftUI

struct HistoryView: View {
    let reunions: [Reunion]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                header

                ForEach(reunions) { reunion in
                    NavigationLink {
                        YearScrapbookView(reunion: reunion)
                    } label: {
                        YearCard(reunion: reunion)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("History")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            Text("Family history")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Text("Tap a year to open its full scrapbook page with hosts, attendees, photos, notable events, and memories.")
                .foregroundStyle(.secondary)
        }
        .crestCard()
    }
}

private struct YearCard: View {
    let reunion: Reunion

    var body: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            CoverPlaceholder(label: reunion.coverLabel, height: 160)

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                    Text(String(reunion.year))
                        .font(.system(size: 44, weight: .bold, design: .serif))
                        .foregroundStyle(.crestCrimson)

                    Text(reunion.location)
                        .font(.headline)
                        .foregroundStyle(.crestInk)

                    Text("Hosted by \(reunion.hosts.map(\.preferredName).joined(separator: ", "))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: CrestSpacing.sm) {
                    StatusPill(text: "\(reunion.attendees.count) attended", color: .crestGold)
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.secondary)
                }
            }

            if let moment = reunion.notableMoments.first {
                Text(moment)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .crestCard()
    }
}

struct YearScrapbookView: View {
    let reunion: Reunion

    private let columns = [
        GridItem(.adaptive(minimum: 145), spacing: CrestSpacing.md)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                CoverPlaceholder(label: reunion.coverLabel, height: 240)

                titleBlock
                hosts
                notableMoments
                attendees
                photos
                memories
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle(String(reunion.year))
        .navigationBarTitleDisplayMode(.inline)
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            StatusPill(text: reunion.theme, color: .crestGold)

            Text(reunion.title)
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Label(reunion.dateRange, systemImage: "calendar")
                .foregroundStyle(.crestNavy)

            Label(reunion.location, systemImage: "mappin.and.ellipse")
                .foregroundStyle(.secondary)
        }
        .crestCard()
    }

    private var hosts: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Host card")

            ForEach(reunion.hosts) { host in
                HStack(spacing: CrestSpacing.md) {
                    AvatarView(person: host)
                    VStack(alignment: .leading) {
                        Text(host.preferredName)
                            .font(.headline)
                            .foregroundStyle(.crestInk)
                        Text(host.relationshipHint)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .crestInset(.gold)
            }
        }
        .crestCard()
    }

    private var notableMoments: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Notable moments")

            ForEach(Array(reunion.notableMoments.enumerated()), id: \.offset) { index, moment in
                HStack(alignment: .top, spacing: CrestSpacing.md) {
                    Text("\(index + 1)")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(.crestInk)
                        .frame(width: 32, height: 32)
                        .background(.crestGold.opacity(0.32))
                        .clipShape(Circle())

                    Text(moment)
                        .font(.subheadline)
                        .foregroundStyle(.crestInk)

                    Spacer()
                }
                .crestInset(.white)
            }
        }
        .crestCard()
    }

    private var attendees: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Who came")

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 74), spacing: CrestSpacing.md)], spacing: CrestSpacing.md) {
                ForEach(reunion.attendees) { person in
                    VStack(spacing: CrestSpacing.xs) {
                        AvatarView(person: person, size: 54)
                        Text(person.preferredName.components(separatedBy: " ").first ?? person.preferredName)
                            .font(.caption.weight(.semibold))
                            .lineLimit(1)
                            .foregroundStyle(.crestInk)
                    }
                }
            }
        }
        .crestCard()
    }

    private var photos: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Photos and videos")

            LazyVGrid(columns: columns, spacing: CrestSpacing.md) {
                ForEach(reunion.media) { item in
                    NavigationLink {
                        MediaDetailView(item: item)
                    } label: {
                        MediaTile(item: item)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var memories: some View {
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
                        Text("From \(memory.author)")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.crestCrimson)
                    }
                    .crestInset(.white)
                }
                .buttonStyle(.plain)
            }
        }
        .crestCard()
    }
}

#Preview {
    NavigationStack {
        HistoryView(reunions: MockData.history)
    }
}
