import SwiftUI

struct SectionHeader: View {
    let title: String
    var actionTitle: String?
    var action: (() -> Void)?

    var body: some View {
        HStack {
            Text(title)
                .font(.title3.weight(.bold))
                .foregroundStyle(.crestInk)

            Spacer()

            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.crestCrimson)
            }
        }
    }
}

struct AvatarView: View {
    let person: Person
    var size: CGFloat = 48

    private var initials: String {
        person.preferredName
            .split(separator: " ")
            .prefix(2)
            .compactMap(\.first)
            .map(String.init)
            .joined()
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(person.avatarTone.color)

            Text(initials)
                .font(.system(size: size * 0.34, weight: .bold, design: .rounded))
                .foregroundStyle(person.avatarTone.foreground)
        }
        .frame(width: size, height: size)
        .overlay(Circle().stroke(.white, lineWidth: 2))
        .shadow(color: .crestNavy.opacity(0.08), radius: 8, x: 0, y: 4)
        .accessibilityLabel(person.preferredName)
    }
}

struct StatusPill: View {
    let text: String
    var color: Color = .crestGold
    var foreground: Color = .crestInk

    var body: some View {
        Text(text)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .foregroundStyle(foreground)
            .background(color.opacity(0.18))
            .clipShape(Capsule())
    }
}

struct StatCard: View {
    let value: String
    let label: String
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            Image(systemName: systemImage)
                .font(.title3.weight(.bold))
                .foregroundStyle(.crestCrimson)

            Text(value)
                .font(.title2.weight(.bold))
                .foregroundStyle(.crestInk)

            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .crestCard(background: .white.opacity(0.74))
    }
}

struct MediaTile: View {
    let item: MediaItem

    var body: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [item.tone.color, .crestNavy.opacity(0.78)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 124)

                StatusPill(text: item.type, color: .white, foreground: .crestNavy)
                    .padding(10)

                VStack {
                    Spacer()
                    HStack {
                        Image(systemName: item.type == "Video" ? "play.circle.fill" : "photo.fill")
                            .font(.title2)
                        Spacer()
                    }
                    .foregroundStyle(.white)
                    .padding()
                }
            }

            Text(item.title)
                .font(.headline)
                .foregroundStyle(.crestInk)

            Text(item.eventTag)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .crestCard(background: .white.opacity(0.78))
    }
}

struct CoverPlaceholder: View {
    let label: String
    var height: CGFloat = 220

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [.crestNavy, .crestCrimson, .crestGold],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(.white.opacity(0.12))
                .frame(width: 180, height: 180)
                .offset(x: 210, y: -70)

            VStack(alignment: .leading, spacing: 6) {
                Image(systemName: "photo.on.rectangle.angled")
                    .font(.title.weight(.bold))

                Text(label)
                    .font(.title2.weight(.bold))
            }
            .foregroundStyle(.white)
            .padding(CrestSpacing.lg)
        }
        .frame(height: height)
        .clipShape(RoundedRectangle(cornerRadius: CrestRadius.lg, style: .continuous))
    }
}

struct TimelineRow: View {
    let item: ScheduleItem

    var body: some View {
        HStack(alignment: .top, spacing: CrestSpacing.md) {
            VStack(spacing: 4) {
                Text(item.day)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.crestCrimson)
                Text(item.time)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(width: 72)

            VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                Text(item.title)
                    .font(.headline)
                    .foregroundStyle(.crestInk)
                Text(item.location)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.crestNavy)
                Text(item.note)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .crestCard(background: .white.opacity(0.74))
    }
}

struct QRPreviewCard: View {
    let code: String
    var height: CGFloat = 160
    var iconSize: CGFloat = 64

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous)
                .fill(.white.opacity(0.82))
                .frame(height: height)
                .overlay(
                    RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous)
                        .stroke(.crestNavy.opacity(0.08), lineWidth: 1)
                )

            VStack(spacing: CrestSpacing.sm) {
                Image(systemName: "qrcode")
                    .font(.system(size: iconSize))
                    .foregroundStyle(.crestNavy)
                Text(code)
                    .font(.headline.monospaced())
                    .foregroundStyle(.crestCrimson)
            }
        }
    }
}

struct DemoSuccessBanner: View {
    let message: String

    var body: some View {
        Label(message, systemImage: "checkmark.seal.fill")
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(.crestNavy)
            .frame(maxWidth: .infinity, alignment: .leading)
            .crestInset(.gold)
    }
}

struct MediaDetailView: View {
    let item: MediaItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                MediaTile(item: item)

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: item.eventTag, color: .crestGold)

                    Text(item.title)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text(item.caption)
                        .font(.body)
                        .foregroundStyle(.secondary)

                    Label("Uploaded by \(item.uploadedBy)", systemImage: "person.crop.circle.fill")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.crestCrimson)

                    Label("\(item.reactions) family reactions", systemImage: "heart.fill")
                        .font(.subheadline)
                        .foregroundStyle(.crestNavy)
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "Tags")
                    FlowTagRow(items: item.tags.isEmpty ? [item.type, item.eventTag] : item.tags)
                }
                .crestCard()

                DemoSuccessBanner(message: "Demo mode: comments, reactions, and tagging are simulated.")
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle(item.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AnnouncementDetailView: View {
    let announcement: Announcement

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: announcement.audience, color: .crestGold)

                    Text(announcement.title)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text(announcement.body)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    Label("Posted by \(announcement.postedBy)", systemImage: "person.crop.circle")
                    Label(announcement.postedDate, systemImage: "calendar")
                    Label(announcement.isPinned ? "Pinned on Home" : "Announcement archive", systemImage: announcement.isPinned ? "pin.fill" : "tray.fill")
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.crestNavy)
                .crestCard()
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Announcement")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MemoryDetailView: View {
    let memory: Memory

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    if let year = memory.year {
                        StatusPill(text: "\(year) memory", color: .crestGold)
                    }

                    Text(memory.title)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text(memory.body)
                        .font(.body)
                        .foregroundStyle(.secondary)

                    Text("Shared by \(memory.author)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.crestCrimson)
                }
                .crestCard()

                DemoSuccessBanner(message: "Demo mode: this memory can be opened, reviewed, and archived.")
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Memory")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PollDetailView: View {
    let poll: Poll

    @State private var selectedOption: String?
    @State private var hasVoted = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: poll.deadline, color: .crestGold)

                    Text(poll.question)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text("Pick an option to see the demo vote state update instantly.")
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "Options")

                    ForEach(poll.options, id: \.self) { option in
                        Button {
                            selectedOption = option
                        } label: {
                            HStack {
                                Image(systemName: selectedOption == option ? "largecircle.fill.circle" : "circle")
                                    .foregroundStyle(.crestCrimson)

                                VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                                    Text(option)
                                        .font(.headline)
                                        .foregroundStyle(.crestInk)
                                    Text("\(votes(for: option)) votes")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()
                            }
                            .crestInset(selectedOption == option ? .gold : .white)
                        }
                        .buttonStyle(.plain)
                    }

                    Button {
                        hasVoted = selectedOption != nil
                    } label: {
                        Text(hasVoted ? "Vote Saved" : "Save Vote")
                    }
                    .buttonStyle(PrimaryCrestButtonStyle())
                    .disabled(selectedOption == nil)
                }
                .crestCard()

                if hasVoted {
                    DemoSuccessBanner(message: "Your demo vote was saved for this session.")
                }
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Poll")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func votes(for option: String) -> Int {
        let base = poll.results[option] ?? 0
        return hasVoted && selectedOption == option ? base + 1 : base
    }
}

struct FlowTagRow: View {
    let items: [String]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: CrestSpacing.sm)], alignment: .leading, spacing: CrestSpacing.sm) {
            ForEach(items, id: \.self) { item in
                StatusPill(text: item, color: .crestRose, foreground: .crestCrimson)
            }
        }
    }
}
