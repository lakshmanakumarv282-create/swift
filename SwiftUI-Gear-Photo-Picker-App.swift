import SwiftUI
import PhotosUI
import UIKit

struct GearPhotoScreen: View {
    @State private var selection: PhotosPickerItem?
    @State private var photo: UIImage?
    @State private var message = ""

    var body: some View {
        VStack(spacing: 20) {
            if let photo {
                Image(uiImage: photo)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 250)
            }
            PhotosPicker("Choose gear photo", selection: $selection, matching: .images)
            Text(message)
        }
        .padding()
        .task(id: selection) {
            photo = nil
            message = ""
            guard let selection else { return }
            do {
                let data = try await selection.loadTransferable(type: Data.self)
                guard !Task.isCancelled else { return }
                photo = data.flatMap { UIImage(data: $0) }
                if photo == nil { message = "Unable to open image" }
            } catch {
                if !Task.isCancelled { message = error.localizedDescription }
            }
        }
    }
}

@main
struct GearPhotoPickerApp: App {
    var body: some Scene {
        WindowGroup { GearPhotoScreen() }
    }
}
