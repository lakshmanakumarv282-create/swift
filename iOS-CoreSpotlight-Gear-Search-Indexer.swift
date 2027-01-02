import CoreSpotlight
import Foundation
import UniformTypeIdentifiers

struct GearSearchRecord {
    let identifier: String
    let name: String
    let brand: String
    let category: String
    let notes: String
}

final class GearSearchIndexer {
    private let index = CSSearchableIndex.default()

    func index(_ gear: GearSearchRecord) async throws {
        let attributes = CSSearchableItemAttributeSet(contentType: .item)
        attributes.title = gear.name
        attributes.contentDescription = gear.notes
        attributes.keywords = [gear.brand, gear.category]

        let item = CSSearchableItem(
            uniqueIdentifier: gear.identifier,
            domainIdentifier: "photography.gear",
            attributeSet: attributes
        )

        try await index.indexSearchableItems([item])
    }

    func remove(identifier: String) async throws {
        try await index.deleteSearchableItems(withIdentifiers: [identifier])
    }

    func removeAll() async throws {
        try await index.deleteAllSearchableItems()
    }
}
