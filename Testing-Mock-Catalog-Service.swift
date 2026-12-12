protocol CatalogService {
    func names() -> [String]
}

struct MockCatalog: CatalogService {
    let records: [String]
    func names() -> [String] { records }
}

struct CatalogSearch {
    let service: any CatalogService

    func matches(_ prefix: String) -> [String] {
        service.names().filter { $0.hasPrefix(prefix) }
    }
}

let search = CatalogSearch(service: MockCatalog(records: ["Lens", "Light", "Camera"]))
precondition(search.matches("L") == ["Lens", "Light"])
precondition(search.matches("Z").isEmpty)
print("Mock service tests passed")
