import SwiftUI

struct RSVPView: View {
    let reunion: Reunion

    @Environment(\.dismiss) private var dismiss
    @State private var status: RSVPStatus = .going
    @State private var adults = 2
    @State private var children = 1
    @State private var needsLodging = true
    @State private var dietaryNeeds = "Vegetarian option for one person"
    @State private var accessibilityNeeds = ""
    @State private var volunteerForPhotos = true
    @State private var didSubmit = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                header
                if didSubmit {
                    DemoSuccessBanner(message: "RSVP saved for this demo session.")
                }
                household
                logistics
                volunteer
                submit
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("RSVP")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            Text("Are you coming this year?")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Text("Help the host plan food, lodging, accessibility, and activities for \(reunion.title).")
                .font(.body)
                .foregroundStyle(.secondary)

            Picker("RSVP status", selection: $status) {
                ForEach(RSVPStatus.allCases) { status in
                    Text(status.rawValue).tag(status)
                }
            }
            .pickerStyle(.segmented)
        }
        .crestCard()
    }

    private var household: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Household")

            Stepper("Adults: \(adults)", value: $adults, in: 0...12)
            Stepper("Children: \(children)", value: $children, in: 0...12)

            HStack {
                Label("\(adults + children) total attending", systemImage: "person.2.fill")
                    .font(.headline)
                    .foregroundStyle(.crestNavy)
                Spacer()
            }
            .crestInset(.gold)
        }
        .crestCard()
    }

    private var logistics: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Logistics")

            Toggle("Need lodging or cabin help", isOn: $needsLodging)
                .tint(.crestCrimson)

            VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                Text("Dietary needs")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
                TextField("Anything the host should know?", text: $dietaryNeeds, axis: .vertical)
                    .crestFieldChrome()
            }

            VStack(alignment: .leading, spacing: CrestSpacing.xs) {
                Text("Accessibility needs")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
                TextField("Mobility, seating, captions, etc.", text: $accessibilityNeeds, axis: .vertical)
                    .crestFieldChrome()
            }
        }
        .crestCard()
    }

    private var volunteer: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Ways to help")

            Toggle("Help with photo scanning table", isOn: $volunteerForPhotos)
                .tint(.crestCrimson)

            HStack {
                Image(systemName: "sparkles")
                    .foregroundStyle(.crestGold)
                Text("Hosts can see volunteer interests in the dashboard.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .crestInset(.white)
        }
        .crestCard()
    }

    private var submit: some View {
        Button {
            didSubmit = true
        } label: {
            Text(didSubmit ? "Update RSVP" : "Save RSVP")
        }
        .buttonStyle(PrimaryCrestButtonStyle())
    }
}

#Preview {
    NavigationStack {
        RSVPView(reunion: MockData.currentReunion)
    }
}
