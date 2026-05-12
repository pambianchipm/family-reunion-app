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
