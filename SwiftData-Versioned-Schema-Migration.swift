import Foundation
import SwiftData

enum GearSchemaV1: VersionedSchema {
    static var versionIdentifier = Schema.Version(1, 0, 0)
    static var models: [any PersistentModel.Type] {
        [Gear.self]
    }

    @Model
    final class Gear {
        var name: String
        var brand: String

        init(name: String, brand: String) {
            self.name = name
            self.brand = brand
        }
    }
}

enum GearSchemaV2: VersionedSchema {
    static var versionIdentifier = Schema.Version(2, 0, 0)
    static var models: [any PersistentModel.Type] {
        [Gear.self]
    }

    @Model
    final class Gear {
        var name: String
        var brand: String
        var isFavorite: Bool

        init(name: String, brand: String, isFavorite: Bool = false) {
            self.name = name
            self.brand = brand
            self.isFavorite = isFavorite
        }
    }
}

enum GearMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] {
        [GearSchemaV1.self, GearSchemaV2.self]
    }

    static var stages: [MigrationStage] {
        [.lightweight(fromVersion: GearSchemaV1.self, toVersion: GearSchemaV2.self)]
    }
}

func makeGearModelContainer() throws -> ModelContainer {
    let schema = Schema(versionedSchema: GearSchemaV2.self)
    let configuration = ModelConfiguration(schema: schema)
    return try ModelContainer(
        for: schema,
        migrationPlan: GearMigrationPlan.self,
        configurations: [configuration]
    )
}
