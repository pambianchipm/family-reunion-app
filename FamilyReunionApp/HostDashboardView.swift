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

            DashboardChecklistRow(title: "Send invite QR", isComplete: true)
            DashboardChecklistRow(title: "Collect RSVPs", isComplete: false)
            DashboardChecklistRow(title: "Finalize cabin assignments", isComplete: false)
            DashboardChecklistRow(title: "Pick archive cover photo", isComplete: false)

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

            ZStack {
                RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous)
                    .fill(.white)
                    .frame(height: 180)

                VStack(spacing: CrestSpacing.sm) {
                    Image(systemName: "qrcode")
                        .font(.system(size: 72))
                        .foregroundStyle(.crestNavy)
                    Text("CHASE-2027")
                        .font(.headline.monospaced())
                        .foregroundStyle(.crestCrimson)
                }
            }

            Label("Share this QR or invite link with family members.", systemImage: "square.and.arrow.up")
                .foregroundStyle(.secondary)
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
                        Text("\(signUp.claimed)/\(signUp.needed)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.crestCrimson)
                    }

                    ProgressView(value: Double(signUp.claimed), total: Double(signUp.needed))
                        .tint(.crestGold)

                    Text(signUp.note)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.crestMist.opacity(0.45))
                .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
            }
        }
        .crestCard()
    }

    private var archive: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Archive handoff")

            DashboardChecklistRow(title: "Confirm final attendee list", isComplete: false)
            DashboardChecklistRow(title: "Choose 240px hero cover photo", isComplete: false)
            DashboardChecklistRow(title: "Add numbered notable moments", isComplete: true)
            DashboardChecklistRow(title: "Publish year scrapbook", isComplete: false)

            Text("After publishing, the outgoing host or matriarch can start the next reunion wizard.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .crestCard()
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
        .padding()
        .background(.white.opacity(0.64))
        .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        HostDashboardView(reunion: MockData.currentReunion)
    }
}
