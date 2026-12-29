protocol GearCatalogProviding {
    func availableGear() -> [String]
}

struct LocalGearCatalog: GearCatalogProviding {
    let records: [String]

    func availableGear() -> [String] {
        records
    }
}

struct GearCatalogService {
    private let catalog: any GearCatalogProviding

    init(catalog: any GearCatalogProviding) {
        self.catalog = catalog
    }

    func search(_ query: String) -> [String] {
        catalog.availableGear().filter {
            $0.localizedCaseInsensitiveContains(query)
        }
    }
}

struct ApplicationDependencies {
    let catalog: any GearCatalogProviding

    func makeGearCatalogService() -> GearCatalogService {
        GearCatalogService(catalog: catalog)
    }
}

let dependencies = ApplicationDependencies(
    catalog: LocalGearCatalog(records: ["Mirrorless Camera", "Portrait Lens", "Studio Light"])
)

let gearService = dependencies.makeGearCatalogService()
precondition(gearService.search("lens") == ["Portrait Lens"])
print(gearService.search("studio"))
