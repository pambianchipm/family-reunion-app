import SwiftUI

struct ScheduleView: View {
    let reunion: Reunion

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                    StatusPill(text: reunion.dateRange, color: .crestGold)

                    Text("Weekend schedule")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text(reunion.venueNotes)
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                VStack(spacing: CrestSpacing.md) {
                    ForEach(reunion.schedule) { item in
                        NavigationLink {
                            ScheduleDetailView(item: item)
                        } label: {
                            TimelineRow(item: item)
                        }
                        .buttonStyle(.plain)
                    }
                }

                lodgingCard
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Schedule")
    }

    private var lodgingCard: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Lodging notes")

            lodgingRow("Cabin assignments open after RSVPs are confirmed.", systemImage: "house.lodge.fill")
            lodgingRow("Accessibility and dietary notes are collected in RSVP.", systemImage: "heart.text.square.fill")
            lodgingRow("Parking passes will be shared in announcements.", systemImage: "car.fill")
        }
        .crestCard()
    }

    private func lodgingRow(_ text: String, systemImage: String) -> some View {
        Label(text, systemImage: systemImage)
            .font(.subheadline)
            .foregroundStyle(.crestInk)
            .frame(maxWidth: .infinity, alignment: .leading)
            .crestInset(.rose)
    }
}

private struct ScheduleDetailView: View {
    let item: ScheduleItem

    @State private var addedToCalendar = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: "\(item.day) at \(item.time)", color: .crestGold)

                    Text(item.title)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Label(item.location, systemImage: "mappin.and.ellipse")
                        .font(.headline)
                        .foregroundStyle(.crestNavy)

                    Text(item.detail)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "Map preview")

                    ZStack(alignment: .bottomLeading) {
                        RoundedRectangle(cornerRadius: CrestRadius.lg, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [.crestMist, .crestPorcelain, .crestRose],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(height: 180)

                        Label(item.location, systemImage: "location.fill")
                            .font(.headline)
                            .foregroundStyle(.crestNavy)
                            .padding(CrestSpacing.md)
                    }
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "What to bring")

                    Label(item.packingNote, systemImage: "backpack.fill")
                        .font(.subheadline)
                        .foregroundStyle(.crestInk)
                        .crestInset(.white)

                    Button {
                        addedToCalendar = true
                    } label: {
                        Label(addedToCalendar ? "Added to Calendar" : "Add to Calendar", systemImage: "calendar.badge.plus")
                    }
                    .buttonStyle(PrimaryCrestButtonStyle())
                }
                .crestCard()

                if addedToCalendar {
                    DemoSuccessBanner(message: "Calendar event added in demo mode.")
                }
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle(item.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ScheduleView(reunion: MockData.currentReunion)
    }
}
