import SwiftUI

struct GearCardStyle: ViewModifier {
    let isFavorite: Bool

    func body(content: Content) -> some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(isFavorite ? Color.orange : Color.gray.opacity(0.25), lineWidth: 1)
            }
            .accessibilityElement(children: .combine)
    }
}

extension View {
    func gearCardStyle(isFavorite: Bool = false) -> some View {
        modifier(GearCardStyle(isFavorite: isFavorite))
    }
}

struct GearCardExample: View {
    let name: String
    let category: String
    let isFavorite: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(name, systemImage: "camera")
                .font(.headline)
            Text(category)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            if isFavorite {
                Label("Favorite equipment", systemImage: "star.fill")
                    .font(.caption)
            }
        }
        .gearCardStyle(isFavorite: isFavorite)
    }
}

struct GearCardPreviewScreen: View {
    var body: some View {
        VStack(spacing: 16) {
            GearCardExample(name: "Mirrorless Camera", category: "Camera", isFavorite: true)
            GearCardExample(name: "Wide Angle Lens", category: "Lens", isFavorite: false)
        }
        .padding()
    }
}
