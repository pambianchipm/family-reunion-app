import SwiftUI

struct NewReunionWizardView: View {
    let previousReunion: Reunion
    var onCreate: (Reunion) -> Void = { _ in }

    @Environment(\.dismiss) private var dismiss
    @State private var step = 0
    @State private var year = 2028
    @State private var host = "Maya Chase"
    @State private var dateRange = "July 8-10, 2028"
    @State private var location = "Lakeview Lodge, Michigan"
    @State private var theme = "Golden Roots"
    @State private var scheduleSource = "Copy last year's schedule"
    @State private var lodging = "Cabins, hotel block, and RV parking"
    @State private var didCreate = false

    private let stepTitles = [
        "Year and host",
        "Date",
        "Location",
        "Theme",
        "Schedule",
        "Lodging",
        "Invite"
    ]

    var body: some View {
        VStack(spacing: 0) {
            if didCreate {
                successView
            } else {
                progress

                ScrollView {
                    VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                        stepHeader
                        stepContent
                    }
                    .padding(CrestSpacing.md)
                }
                .porcelainBackground()

                footer
            }
        }
        .navigationTitle("+ New Reunion")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Close") {
                    dismiss()
                }
            }
        }
    }

    private var progress: some View {
        VStack(spacing: CrestSpacing.xs) {
            ProgressView(value: Double(step + 1), total: Double(stepTitles.count))
                .tint(.crestCrimson)

            Text("Step \(step + 1) of \(stepTitles.count)")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.white.opacity(0.72))
    }

    private var stepHeader: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            StatusPill(text: "From \(previousReunion.year) archive", color: .crestGold)

            Text(stepTitles[step])
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Text(description(for: step))
                .foregroundStyle(.secondary)
        }
        .crestCard()
    }

    @ViewBuilder
    private var stepContent: some View {
        switch step {
        case 0:
            formCard {
                Stepper("Reunion year: \(year)", value: $year, in: previousReunion.year + 1...previousReunion.year + 10)
                TextField("Host or co-hosts", text: $host)
                    .crestFieldChrome()
                helper("The outgoing host can nominate the next host; the matriarch/admin can always adjust it.")
            }
        case 1:
            formCard {
                TextField("Date range", text: $dateRange)
                    .crestFieldChrome()
                helper("Default from the design spec: second Saturday of July, with Friday arrival and Sunday brunch.")
            }
        case 2:
            formCard {
                TextField("Location and venue", text: $location, axis: .vertical)
                    .crestFieldChrome()
                helper("Include venue notes, accessibility notes, map links, and repeat-venue details.")
            }
        case 3:
            formCard {
                TextField("Theme", text: $theme)
                    .crestFieldChrome()
                ColorSwatchRow()
                helper("Themes can update the cover image and small accent moments while keeping the crest palette.")
            }
        case 4:
            formCard {
                Picker("Schedule source", selection: $scheduleSource) {
                    Text("Copy last year's schedule").tag("Copy last year's schedule")
                    Text("Use standard template").tag("Use standard template")
                    Text("Start blank").tag("Start blank")
                }
                .pickerStyle(.inline)
            }
        case 5:
            formCard {
                TextField("Lodging and logistics", text: $lodging, axis: .vertical)
                    .crestFieldChrome()
                helper("Collect cabin needs, parking, what to bring, dietary toggles, and accessibility notes.")
            }
        default:
            launchCard
        }
    }

    private func formCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            content()
        }
        .crestCard()
    }

    private func helper(_ text: String) -> some View {
        Label(text, systemImage: "info.circle.fill")
            .font(.caption)
            .foregroundStyle(.secondary)
    }

    private var launchCard: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "\(year) is ready to launch")

            SummaryRow(label: "Host", value: host)
            SummaryRow(label: "Date", value: dateRange)
            SummaryRow(label: "Location", value: location)
            SummaryRow(label: "Theme", value: theme)
            SummaryRow(label: "Schedule", value: scheduleSource)
            SummaryRow(label: "Logistics", value: lodging)

            QRPreviewCard(code: "CHASE-\(year)", height: 150, iconSize: 56)

            Text("Create Reunion switches the new year into Planning state, grants host editing access, and prepares the invite QR.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .crestCard()
    }

    private var footer: some View {
        HStack(spacing: CrestSpacing.md) {
            Button {
                step = max(step - 1, 0)
            } label: {
                Text("Back")
            }
            .buttonStyle(SecondaryCrestButtonStyle())
            .disabled(step == 0)

            Button {
                if step == stepTitles.count - 1 {
                    onCreate(createdReunion)
                    didCreate = true
                } else {
                    step += 1
                }
            } label: {
                Text(step == stepTitles.count - 1 ? "Create Reunion" : "Next")
            }
            .buttonStyle(PrimaryCrestButtonStyle())
        }
        .padding()
        .background(.white.opacity(0.72))
    }

    private func description(for step: Int) -> String {
        switch step {
        case 0:
            "Choose the next year and who will host it."
        case 1:
            "Set the reunion weekend and arrival window."
        case 2:
            "Confirm the city, venue, and notes families need."
        case 3:
            "Give the year a theme while keeping the Chase crest palette."
        case 4:
            "Reuse what worked last year or start fresh."
        case 5:
            "Capture lodging, packing, and accessibility details."
        default:
            "Review the new reunion and prepare the invite."
        }
    }

    private var successView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    StatusPill(text: "Planning state", color: .crestGold)

                    Text("\(year) reunion created")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text("\(host) can now use host tools, share the invite QR, and start collecting RSVPs.")
                        .foregroundStyle(.secondary)

                    QRPreviewCard(code: "CHASE-\(year)", height: 150, iconSize: 56)
                }
                .crestCard()

                DemoSuccessBanner(message: "New reunion creation is simulated for this demo.")

                Button {
                    dismiss()
                } label: {
                    Text("Done")
                }
                .buttonStyle(PrimaryCrestButtonStyle())
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
    }

    private var createdReunion: Reunion {
        Reunion(
            id: String(year),
            year: year,
            state: .planning,
            title: "Chase Family Reunion \(year)",
            dateRange: dateRange,
            location: location,
            venueNotes: lodging,
            theme: theme,
            hosts: previousReunion.hosts,
            attendees: previousReunion.attendees,
            coverLabel: location.components(separatedBy: ",").first ?? location,
            notableMoments: [
                "New reunion created from the host wizard.",
                "Schedule source: \(scheduleSource).",
                "Invite code prepared for family sharing."
            ],
            memories: [],
            media: previousReunion.media,
            schedule: previousReunion.schedule,
            polls: previousReunion.polls,
            announcements: previousReunion.announcements,
            signUps: previousReunion.signUps
        )
    }
}

private struct ColorSwatchRow: View {
    private let swatches: [Color] = [.crestCrimson, .crestGold, .crestNavy, .crestPorcelain, .crestInk]

    var body: some View {
        HStack {
            ForEach(swatches.indices, id: \.self) { index in
                Circle()
                    .fill(swatches[index])
                    .frame(width: 34, height: 34)
                    .overlay(Circle().stroke(.white, lineWidth: 2))
            }
        }
    }
}

private struct SummaryRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .top) {
            Text(label)
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)
                .frame(width: 74, alignment: .leading)

            Text(value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.crestInk)

            Spacer()
        }
    }
}

#Preview {
    NavigationStack {
        NewReunionWizardView(previousReunion: MockData.currentReunion)
    }
}
