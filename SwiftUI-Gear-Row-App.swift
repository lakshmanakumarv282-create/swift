import SwiftUI

struct GearRow: View {
    let name: String
    let quantity: Int

    var body: some View {
        HStack {
            Image(systemName: "camera")
            Text(name)
            Spacer()
            Text("\(quantity)")
        }
        .padding()
    }
}

@main
struct GearRowApp: App {
    var body: some Scene {
        WindowGroup {
            VStack {
                GearRow(name: "Camera", quantity: 1)
                GearRow(name: "Lens", quantity: 2)
            }
        }
    }
}
