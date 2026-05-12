import SwiftUI

struct AlbumView: View {
    let reunion: Reunion

    private let columns = [
        GridItem(.adaptive(minimum: 160), spacing: CrestSpacing.md)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                uploadHero
                featured
                mediaGrid
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Album")
    }

    private var uploadHero: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            HStack {
                VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                    Text("Shared family album")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text("Upload photos and videos, tag people, and keep every year connected to the archive.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: "camera.fill")
                    .font(.system(size: 42))
                    .foregroundStyle(.crestCrimson)
            }

            Button {
            } label: {
                Label("Upload photo or video", systemImage: "plus")
            }
            .buttonStyle(PrimaryCrestButtonStyle())
        }
        .crestCard()
    }

    private var featured: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Featured memory")

            if let item = reunion.media.first {
                HStack(alignment: .top, spacing: CrestSpacing.md) {
                    MediaTile(item: item)
                        .frame(width: 170)

                    VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                        StatusPill(text: item.eventTag, color: .crestGold)
                        Text(item.title)
                            .font(.title3.weight(.bold))
                            .foregroundStyle(.crestInk)
                        Text(item.caption)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("Uploaded by \(item.uploadedBy)")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.crestCrimson)
                    }

                    Spacer()
                }
            }
        }
        .crestCard()
    }

    private var mediaGrid: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "All media")

            LazyVGrid(columns: columns, spacing: CrestSpacing.md) {
                ForEach(reunion.media) { item in
                    MediaTile(item: item)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        AlbumView(reunion: MockData.currentReunion)
    }
}
