import SwiftUI

struct DebouncedSearchScreen: View {
    @State private var query = ""
    @State private var results: [String] = []
    private let catalog = ["Camera", "Tripod", "Wide Lens", "Flash", "Zoom Lens"]

    var body: some View {
        NavigationStack {
            List(results, id: \.self) { Text($0) }
                .navigationTitle("Catalog Search")
                .searchable(text: $query)
                .task(id: query) {
                    let term = query
                    do {
                        try await Task.sleep(nanoseconds: 350_000_000)
                        try Task.checkCancellation()
                        results = term.isEmpty ? catalog : catalog.filter {
                            $0.localizedCaseInsensitiveContains(term)
                        }
                    } catch {
                        return
                    }
                }
        }
    }
}

@main
struct DebouncedSearchApp: App {
    var body: some Scene {
        WindowGroup { DebouncedSearchScreen() }
    }
}
