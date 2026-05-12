import SwiftUI

private enum FamilyMode: String, CaseIterable, Identifiable {
    case directory = "Directory"
    case tree = "Tree"

    var id: String { rawValue }
}

struct FamilyView: View {
    let people: [Person]

    @State private var mode: FamilyMode = .directory
    @State private var searchText = ""

    private var filteredPeople: [Person] {
        guard !searchText.isEmpty else { return people }
        return people.filter {
            $0.preferredName.localizedCaseInsensitiveContains(searchText) ||
                $0.branch.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                header

                Picker("Family mode", selection: $mode) {
                    ForEach(FamilyMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)

                if mode == .directory {
                    directory
                } else {
                    tree
                }
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Family")
        .searchable(text: $searchText, prompt: "Search family")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            Text("Family directory")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Text("Find relatives, see attendance history, and understand how each branch connects.")
                .foregroundStyle(.secondary)
        }
        .crestCard()
    }

    private var directory: some View {
        VStack(spacing: CrestSpacing.md) {
            ForEach(filteredPeople) { person in
                NavigationLink {
                    PersonDetailView(person: person)
                } label: {
                    PersonRow(person: person)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var tree: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Chase family tree")

            TreeBranchCard(title: "Matriarch", people: [MockData.ruth])
            TreeBranchCard(title: "Ruth's children", people: [MockData.bill, MockData.linda])
            TreeBranchCard(title: "Next generation", people: [MockData.maya, MockData.theo])

            Text("Prototype note: the production app should support correction requests, duplicate merges, historical relatives, and guardian-managed child profiles.")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, CrestSpacing.sm)
        }
        .crestCard()
    }
}

private struct PersonRow: View {
    let person: Person

    var body: some View {
        HStack(spacing: CrestSpacing.md) {
            AvatarView(person: person)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(person.preferredName)
                        .font(.headline)
                        .foregroundStyle(.crestInk)

                    if person.isChild {
                        StatusPill(text: "Child", color: .crestRose, foreground: .crestCrimson)
                    }
                }

                Text(person.relationshipHint)
                    .font(.subheadline)
                    .foregroundStyle(.crestNavy)

                Text("\(person.branch) - \(person.attendanceYears.count) reunions")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)
        }
        .crestCard(background: .white.opacity(0.74))
    }
}

private struct PersonDetailView: View {
    let person: Person

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(spacing: CrestSpacing.md) {
                    AvatarView(person: person, size: 88)

                    Text(person.preferredName)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text(person.relationshipHint)
                        .font(.headline)
                        .foregroundStyle(.crestNavy)
                }
                .frame(maxWidth: .infinity)
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "Attendance")

                    FlowLayout(items: person.attendanceYears.map(String.init)) { year in
                        StatusPill(text: year, color: .crestGold)
                    }
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "Profile privacy")

                    Label("Contact details are hidden unless this person shares them.", systemImage: "lock.fill")
                        .foregroundStyle(.secondary)

                    if person.isChild {
                        Label("Managed by a parent or guardian.", systemImage: "figure.and.child.holdinghands")
                            .foregroundStyle(.secondary)
                    }
                }
                .crestCard()
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle(person.preferredName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct TreeBranchCard: View {
    let title: String
    let people: [Person]

    var body: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.crestCrimson)

            HStack(spacing: CrestSpacing.md) {
                ForEach(people) { person in
                    VStack(spacing: CrestSpacing.xs) {
                        AvatarView(person: person, size: 56)
                        Text(person.preferredName.components(separatedBy: " ").first ?? person.preferredName)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.crestInk)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding()
        .background(.crestMist.opacity(0.45))
        .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
    }
}

private struct FlowLayout<Item: Hashable, Content: View>: View {
    let items: [Item]
    let content: (Item) -> Content

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 68), spacing: CrestSpacing.sm)], alignment: .leading, spacing: CrestSpacing.sm) {
            ForEach(items, id: \.self) { item in
                content(item)
            }
        }
    }
}

#Preview {
    NavigationStack {
        FamilyView(people: MockData.people)
    }
}
