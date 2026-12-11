protocol Repository {
    associatedtype Item: Identifiable
    mutating func save(_ item: Item)
    func find(_ id: Item.ID) -> Item?
    mutating func remove(_ id: Item.ID)
}

struct MemoryRepository<Item: Identifiable>: Repository {
    private var records: [Item.ID: Item] = [:]

    mutating func save(_ item: Item) {
        records[item.id] = item
    }

    func find(_ id: Item.ID) -> Item? {
        records[id]
    }

    mutating func remove(_ id: Item.ID) {
        records.removeValue(forKey: id)
    }
}

struct Lens: Identifiable {
    let id: Int
    let name: String
}

var repository = MemoryRepository<Lens>()
repository.save(Lens(id: 1, name: "50mm"))
print(repository.find(1)?.name ?? "Missing")
repository.remove(1)
print(repository.find(1) == nil)
