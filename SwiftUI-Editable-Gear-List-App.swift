import SwiftUI

struct EditableGearList: View {
    @State private var gear = ["Camera", "Tripod", "Lens", "Flash"]

    var body: some View {
        NavigationStack {
            List {
                ForEach(gear, id: \.self) { item in
                    Text(item)
                }
                .onDelete { offsets in
                    gear.remove(atOffsets: offsets)
                }
                .onMove { source, destination in
                    gear.move(fromOffsets: source, toOffset: destination)
                }
            }
            .navigationTitle("Gear List")
            .toolbar {
                EditButton()
            }
        }
    }
}

@main
struct EditableGearListApp: App {
    var body: some Scene {
        WindowGroup {
            EditableGearList()
        }
    }
}
