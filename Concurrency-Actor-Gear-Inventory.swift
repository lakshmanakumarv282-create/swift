import Foundation

struct GearRecord: Identifiable, Sendable {
    let id: UUID
    var name: String
    var isAvailable: Bool

    init(id: UUID = UUID(), name: String, isAvailable: Bool = true) {
        self.id = id
        self.name = name
        self.isAvailable = isAvailable
    }
}

actor GearInventoryStore {
    private var records: [UUID: GearRecord] = [:]

    func add(_ record: GearRecord) {
        records[record.id] = record
    }

    func updateAvailability(id: UUID, isAvailable: Bool) throws {
        guard var record = records[id] else {
            throw InventoryError.recordNotFound
        }
        record.isAvailable = isAvailable
        records[id] = record
    }

    func allRecords() -> [GearRecord] {
        records.values.sorted { $0.name < $1.name }
    }
}

enum InventoryError: Error {
    case recordNotFound
}

let inventoryStore = GearInventoryStore()

Task {
    let camera = GearRecord(name: "Mirrorless Camera")
    await inventoryStore.add(camera)
    try await inventoryStore.updateAvailability(id: camera.id, isAvailable: false)
    let records = await inventoryStore.allRecords()
    precondition(records.count == 1)
    precondition(records[0].isAvailable == false)
}
