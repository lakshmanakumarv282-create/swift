import SwiftUI

enum CatalogState {
    case idle
    case loading
    case loaded([String])
    case failed(String)
}

struct AsyncCatalogScreen: View {
    @State private var state = CatalogState.idle
    @State private var simulateFailure = false

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Simulate failure", isOn: $simulateFailure)
            switch state {
            case .idle:
                Text("Ready")
            case .loading:
                ProgressView("Loading catalog")
            case .loaded(let items):
                ForEach(items, id: \.self) { Text($0) }
            case .failed(let message):
                Text(message).foregroundStyle(.red)
            }
            Button("Load catalog") {
                let fail = simulateFailure
                state = .loading
                Task {
                    do {
                        try await Task.sleep(nanoseconds: 700_000_000)
                        state = fail ? .failed("Catalog unavailable") : .loaded(["Lens", "Tripod"])
                    } catch {
                        state = .idle
                    }
                }
            }
            .disabled(isLoading)
        }
        .padding()
    }

    private var isLoading: Bool {
        if case .loading = state { return true }
        return false
    }
}

@main
struct AsyncLoadStateApp: App {
    var body: some Scene {
        WindowGroup { AsyncCatalogScreen() }
    }
}
