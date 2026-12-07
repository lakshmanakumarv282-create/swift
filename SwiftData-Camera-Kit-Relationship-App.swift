import SwiftUI
import SwiftData

@Model
final class CameraKit {
    var name: String
    @Relationship(deleteRule: .cascade, inverse: \KitAccessory.kit)
    var accessories: [KitAccessory] = []
    init(name: String) { self.name = name }
}

@Model
final class KitAccessory {
    var name: String
    var kit: CameraKit?
    init(name: String) { self.name = name }
}

struct CameraKitScreen: View {
    @Environment(\.modelContext) private var context
    @Query private var kits: [CameraKit]

    var body: some View {
        NavigationStack {
            List {
                Button("Create sample kit") {
                    let kit = CameraKit(name: "Travel Kit")
                    context.insert(kit)
                    let accessory = KitAccessory(name: "Tripod")
                    context.insert(accessory)
                    kit.accessories.append(accessory)
                }
                ForEach(kits) { kit in
                    Section(kit.name) {
                        ForEach(kit.accessories) { Text($0.name) }
                        Button("Delete kit", role: .destructive) {
                            context.delete(kit)
                        }
                    }
                }
            }
            .navigationTitle("Camera Kits")
        }
    }
}

@main
struct CameraKitRelationshipApp: App {
    var body: some Scene {
        WindowGroup { CameraKitScreen() }
            .modelContainer(for: [CameraKit.self, KitAccessory.self])
    }
}
