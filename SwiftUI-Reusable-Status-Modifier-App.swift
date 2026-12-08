import SwiftUI

struct GearStatusModifier: ViewModifier {
    let available: Bool

    func body(content: Content) -> some View {
        content
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .foregroundStyle(available ? Color.green : Color.orange)
            .background((available ? Color.green : Color.orange).opacity(0.15), in: Capsule())
    }
}

extension View {
    func gearStatus(available: Bool) -> some View {
        modifier(GearStatusModifier(available: available))
    }
}

struct GearStatusScreen: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Camera available").gearStatus(available: true)
            Text("Lens on loan").gearStatus(available: false)
        }
        .padding()
    }
}

@main
struct GearStatusModifierApp: App {
    var body: some Scene {
        WindowGroup { GearStatusScreen() }
    }
}
