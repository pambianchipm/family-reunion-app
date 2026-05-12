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
                        TimelineRow(item: item)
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

            Label("Cabin assignments open after RSVPs are confirmed.", systemImage: "house.lodge.fill")
                .font(.subheadline)
                .foregroundStyle(.crestInk)

            Label("Accessibility and dietary notes are collected in RSVP.", systemImage: "heart.text.square.fill")
                .font(.subheadline)
                .foregroundStyle(.crestInk)

            Label("Parking passes will be shared in announcements.", systemImage: "car.fill")
                .font(.subheadline)
                .foregroundStyle(.crestInk)
        }
        .crestCard(background: .crestRose.opacity(0.45))
    }
}

#Preview {
    NavigationStack {
        ScheduleView(reunion: MockData.currentReunion)
    }
}
