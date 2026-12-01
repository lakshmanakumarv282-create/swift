struct GearItem: Identifiable {
    let id: Int
    let name: String
    var available: Bool
}

final class InventoryViewModel {
    private(set) var items: [GearItem] = []

    var availableCount: Int {
        items.filter { $0.available }.count
    }

    func add(_ item: GearItem) {
        guard !items.contains(where: { $0.id == item.id }) else { return }
        items.append(item)
    }

    func toggleAvailability(id: Int) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].available.toggle()
    }
}

let model = InventoryViewModel()
model.add(GearItem(id: 1, name: "Camera", available: true))
model.add(GearItem(id: 2, name: "Tripod", available: true))
model.toggleAvailability(id: 1)
print(model.availableCount)
