import SwiftUI

struct AlbumView: View {
    let reunion: Reunion

    @State private var demoMedia: [MediaItem]
    @State private var showingUpload = false

    private let columns = [
        GridItem(.adaptive(minimum: 160), spacing: CrestSpacing.md)
    ]

    init(reunion: Reunion) {
        self.reunion = reunion
        _demoMedia = State(initialValue: reunion.media)
    }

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
        .sheet(isPresented: $showingUpload) {
            NavigationStack {
                MockUploadView { item in
                    demoMedia.insert(item, at: 0)
                    showingUpload = false
                }
            }
        }
    }

    private var uploadHero: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            ViewThatFits(in: .horizontal) {
                heroContent(axis: .horizontal)
                heroContent(axis: .vertical)
            }

            Button {
                showingUpload = true
            } label: {
                Label("Upload photo or video", systemImage: "plus")
            }
            .buttonStyle(PrimaryCrestButtonStyle())
            .accessibilityHint("Opens a mock upload flow for the demo.")
        }
        .crestCard()
    }

    @ViewBuilder
    private func heroContent(axis: Axis) -> some View {
        if axis == .horizontal {
            HStack(alignment: .center, spacing: CrestSpacing.md) {
                VStack(alignment: .leading, spacing: CrestSpacing.sm) {
                    heroCopy
                }

                Spacer()

                Image(systemName: "camera.fill")
                    .font(.system(size: 42))
                    .foregroundStyle(.crestCrimson)
            }
        } else {
            VStack(alignment: .leading, spacing: CrestSpacing.md) {
                Image(systemName: "camera.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(.crestCrimson)
                heroCopy
            }
        }
    }

    private var heroCopy: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.sm) {
            Text("Shared family album")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.crestInk)

            Text("Photos and videos from every year stay connected to the archive.")
                .font(.body)
                .foregroundStyle(.secondary)
        }
    }

    private var featured: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "Featured memory")

            if let item = demoMedia.first {
                NavigationLink {
                    MediaDetailView(item: item)
                } label: {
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
                .buttonStyle(.plain)
            }
        }
        .crestCard()
    }

    private var mediaGrid: some View {
        VStack(alignment: .leading, spacing: CrestSpacing.md) {
            SectionHeader(title: "All media")

            LazyVGrid(columns: columns, spacing: CrestSpacing.md) {
                ForEach(demoMedia) { item in
                    NavigationLink {
                        MediaDetailView(item: item)
                    } label: {
                        MediaTile(item: item)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct MockUploadView: View {
    var onSave: (MediaItem) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var title = "Friday welcome table"
    @State private var caption = "A new demo upload from the arrival table."
    @State private var mediaType = "Photo"
    @State private var eventTag = "Arrival"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CrestSpacing.lg) {
                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    Text("Upload memory")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.crestInk)

                    Text("This creates a mock media item for the current session.")
                        .foregroundStyle(.secondary)
                }
                .crestCard()

                VStack(alignment: .leading, spacing: CrestSpacing.md) {
                    TextField("Title", text: $title)
                        .crestFieldChrome()
                    TextField("Caption", text: $caption, axis: .vertical)
                        .crestFieldChrome()
                    TextField("Type", text: $mediaType)
                        .crestFieldChrome()
                    TextField("Event tag", text: $eventTag)
                        .crestFieldChrome()
                }
                .crestCard()

                Button {
                    let item = MediaItem(
                        id: "demo-upload-\(title.lowercased().replacingOccurrences(of: " ", with: "-"))",
                        title: title,
                        caption: caption,
                        type: mediaType,
                        eventTag: eventTag,
                        uploadedBy: "You",
                        tone: .crimson,
                        tags: ["Demo upload", eventTag, mediaType],
                        reactions: 0
                    )
                    onSave(item)
                } label: {
                    Label("Add to Album", systemImage: "checkmark.circle.fill")
                }
                .buttonStyle(PrimaryCrestButtonStyle())
            }
            .padding(CrestSpacing.md)
        }
        .porcelainBackground()
        .navigationTitle("Mock Upload")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Cancel") {
                    dismiss()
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
