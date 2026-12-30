import Foundation
import Testing

struct TestGear: Identifiable, Equatable, Sendable {
    let id: UUID
    var name: String
}

protocol AsyncGearRepository: Sendable {
    func save(_ gear: TestGear) async
    func gear(withID id: UUID) async -> TestGear?
    func remove(withID id: UUID) async
}

actor InMemoryAsyncGearRepository: AsyncGearRepository {
    private var storage: [UUID: TestGear] = [:]

    func save(_ gear: TestGear) {
        storage[gear.id] = gear
    }

    func gear(withID id: UUID) -> TestGear? {
        storage[id]
    }

    func remove(withID id: UUID) {
        storage.removeValue(forKey: id)
    }

    var count: Int {
        storage.count
    }
}

@Test
func repositorySavesAndLoadsGear() async {
    let repository = InMemoryAsyncGearRepository()
    let gear = TestGear(id: UUID(), name: "Prime Lens")
    await repository.save(gear)
    let stored = await repository.gear(withID: gear.id)
    #expect(stored == gear)
}

@Test
func repositoryRemovesGear() async {
    let repository = InMemoryAsyncGearRepository()
    let gear = TestGear(id: UUID(), name: "Tripod")
    await repository.save(gear)
    await repository.remove(withID: gear.id)
    let stored = await repository.gear(withID: gear.id)
    #expect(stored == nil)
    let count = await repository.count
    #expect(count == 0)
}
