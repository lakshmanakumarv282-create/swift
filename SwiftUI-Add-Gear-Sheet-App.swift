import SwiftUI

struct AddGearSheetScreen: View {
    @State private var items: [String] = []
    @State private var showSheet = false
    @State private var name = ""

    var body: some View {
        NavigationStack {
            List(items.indices, id: \.self) { index in
                Text(items[index])
            }
            .navigationTitle("Inventory")
            .toolbar {
                Button("Add") {
                    name = ""
                    showSheet = true
                }
            }
            .sheet(isPresented: $showSheet) {
                NavigationStack {
                    Form {
                        TextField("Gear name", text: $name)
                    }
                    .navigationTitle("New Gear")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                showSheet = false
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Save") {
                                items.append(name.trimmingCharacters(in: .whitespacesAndNewlines))
                                showSheet = false
                            }
                            .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                    }
                }
            }
        }
    }
}

@main
struct AddGearSheetApp: App {
    var body: some Scene {
        WindowGroup {
            AddGearSheetScreen()
        }
    }
}
