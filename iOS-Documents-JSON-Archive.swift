import Foundation

struct GearArchive: Codable, Equatable {
    let identifier: UUID
    let name: String
    let replacementValue: Double
}

struct GearArchiveStore {
    private let fileManager = FileManager.default

    func save(_ archive: GearArchive, filename: String) throws -> URL {
        let directory = try fileManager.url(
            for: .documentDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )
        let destination = directory.appendingPathComponent(filename)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let data = try encoder.encode(archive)
        try data.write(to: destination, options: .atomic)
        return destination
    }

    func load(filename: String) throws -> GearArchive {
        let directory = try fileManager.url(
            for: .documentDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )
        let source = directory.appendingPathComponent(filename)
        let data = try Data(contentsOf: source)
        return try JSONDecoder().decode(GearArchive.self, from: data)
    }
}

let archiveStore = GearArchiveStore()
let sampleArchive = GearArchive(
    identifier: UUID(),
    name: "Prime Lens",
    replacementValue: 45999
)
let archiveURL = try archiveStore.save(sampleArchive, filename: "gear-archive.json")
let restoredArchive = try archiveStore.load(filename: "gear-archive.json")
precondition(restoredArchive == sampleArchive)
print(archiveURL.lastPathComponent)
