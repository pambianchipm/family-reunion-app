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
                    PersonDetailView(
                        person: person,
                        relatives: people.filter { $0.branch == person.branch && $0.id != person.id }
                    )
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

            Label("Family tree corrections and guardian-managed child profiles will live here.", systemImage: "info.circle.fill")
                .font(.caption)
                .foregroundStyle(.secondary)
                .crestInset(.white)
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
        .crestCard(background: .white.opacity(0.76))
    }
}

private struct PersonDetailView: View {
    let person: Person
    let relatives: [Person]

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

                    Text(person.homeBase)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    SectionHeader(title: "About")

                    Text(person.demoBio)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Label(person.branch, systemImage: "point.3.connected.trianglepath.dotted")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.crestNavy)
                        .crestInset(.mist)
                }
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

                    Label(person.contactNote, systemImage: "lock.fill")
                        .foregroundStyle(.secondary)

                    if person.isChild {
                        Label("Managed by a parent or guardian.", systemImage: "figure.and.child.holdinghands")
                            .foregroundStyle(.secondary)
                    }
                }
                .crestCard()

                if !relatives.isEmpty {
                    VStack(alignment: .leading, spacing: CrestSpacing.md) {
                        SectionHeader(title: "Related relatives")

                        ForEach(relatives) { relative in
                            HStack(spacing: CrestSpacing.md) {
                                AvatarView(person: relative, size: 42)
                                VStack(alignment: .leading) {
                                    Text(relative.preferredName)
                                        .font(.headline)
                                        .foregroundStyle(.crestInk)
                                    Text(relative.relationshipHint)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                            }
                            .crestInset(.white)
                        }
                    }
                    .crestCard()
                }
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
        .crestInset(.mist)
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
