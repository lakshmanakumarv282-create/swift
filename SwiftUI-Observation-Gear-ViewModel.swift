import SwiftUI
import Observation

@Observable
final class GearCatalogModel {
    var items: [String] = ["Camera Body", "Prime Lens"]
    var newItemName = ""

    var itemCount: Int {
        items.count
    }

    func addItem() {
        let cleanedName = newItemName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanedName.isEmpty else { return }
        items.append(cleanedName)
        newItemName = ""
    }

    func removeItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
}

struct GearCatalogScreen: View {
    @State private var model = GearCatalogModel()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(model.items, id: \.self) { item in
                        Text(item)
                    }
                    .onDelete(perform: model.removeItem)
                } header: {
                    Text("Equipment")
                }

                Section {
                    TextField("Gear name", text: $model.newItemName)
                    Button("Add Equipment", action: model.addItem)
                        .disabled(model.newItemName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }

                Section {
                    Text("Total items: \(model.itemCount)")
                }
            }
            .navigationTitle("Gear Catalog")
            .toolbar {
                EditButton()
            }
        }
    }
}
