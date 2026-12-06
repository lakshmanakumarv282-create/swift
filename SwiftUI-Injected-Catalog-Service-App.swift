import SwiftUI

protocol CatalogService: Sendable {
    func fetchNames() async throws -> [String]
}

struct SampleCatalogService: CatalogService {
    func fetchNames() async throws -> [String] {
        try await Task.sleep(nanoseconds: 300_000_000)
        return ["Mirrorless Camera", "Prime Lens", "Light Stand"]
    }
}

@MainActor
final class CatalogModel: ObservableObject {
    @Published private(set) var names: [String] = []
    @Published private(set) var errorMessage = ""
    private let service: any CatalogService

    init(service: any CatalogService) {
        self.service = service
    }

    func reload() async {
        do {
            names = try await service.fetchNames()
            errorMessage = ""
        } catch {
            if !Task.isCancelled { errorMessage = error.localizedDescription }
        }
    }
}

struct InjectedCatalogScreen: View {
    @StateObject private var model = CatalogModel(service: SampleCatalogService())

    var body: some View {
        NavigationStack {
            List {
                ForEach(model.names, id: \.self) { Text($0) }
                if !model.errorMessage.isEmpty { Text(model.errorMessage) }
            }
            .navigationTitle("Service Catalog")
            .task { await model.reload() }
        }
    }
}

@main
struct InjectedCatalogServiceApp: App {
    var body: some Scene {
        WindowGroup { InjectedCatalogScreen() }
    }
}
