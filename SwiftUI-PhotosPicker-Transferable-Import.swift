import PhotosUI
import SwiftUI
import UIKit

struct GearPhotoImporter: View {
    @State private var selection: PhotosPickerItem?
    @State private var photo: UIImage?
    @State private var message = "Choose a gear photo"

    var body: some View {
        VStack(spacing: 16) {
            Group {
                if let photo {
                    Image(uiImage: photo)
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: "camera")
                        .font(.largeTitle)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: 260)

            PhotosPicker(selection: $selection, matching: .images) {
                Text("Import Photo")
            }

            Text(message)
        }
        .padding()
        .onChange(of: selection) { _, newSelection in
            Task {
                await importPhoto(from: newSelection)
            }
        }
    }

    @MainActor
    private func importPhoto(from item: PhotosPickerItem?) async {
        guard let item else { return }
        do {
            guard let data = try await item.loadTransferable(type: Data.self),
                  let image = UIImage(data: data) else {
                message = "Unable to load photo"
                return
            }
            photo = image
            message = "Photo imported"
        } catch {
            message = error.localizedDescription
        }
    }
}

#Preview {
    GearPhotoImporter()
}
