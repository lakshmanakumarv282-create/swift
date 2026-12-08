import SwiftUI

struct AnimatedGearDetailsScreen: View {
    @State private var expanded = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(spacing: 16) {
            Button {
                withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.3)) {
                    expanded.toggle()
                }
            } label: {
                HStack {
                    Text("Camera details")
                    Spacer()
                    Image(systemName: "chevron.down")
                        .rotationEffect(.degrees(expanded ? 180 : 0))
                }
            }
            if expanded {
                VStack(alignment: .leading) {
                    Text("Sensor: Full frame")
                    Text("Condition: Excellent")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .transition(.opacity)
            }
        }
        .padding()
    }
}

@main
struct AnimatedGearDetailsApp: App {
    var body: some Scene {
        WindowGroup { AnimatedGearDetailsScreen() }
    }
}
