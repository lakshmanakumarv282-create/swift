import SwiftUI

struct InventorySummary: Sendable {
    let cameras: Int
    let lenses: Int
}

func fetchCameraCount() async throws -> Int {
    try await Task.sleep(nanoseconds: 400_000_000)
    return 3
}

func fetchLensCount() async throws -> Int {
    try await Task.sleep(nanoseconds: 600_000_000)
    return 7
}

struct ParallelSummaryScreen: View {
    @State private var summary: InventorySummary?
    @State private var loading = false
    @State private var message = ""

    var body: some View {
        VStack(spacing: 16) {
            if loading { ProgressView() }
            if let summary {
                Text("Cameras: \(summary.cameras)")
                Text("Lenses: \(summary.lenses)")
                Text("Total: \(summary.cameras + summary.lenses)")
            }
            Text(message)
            Button("Refresh totals") {
                Task { await reload() }
            }
            .disabled(loading)
        }
        .padding()
        .task { await reload() }
    }

    @MainActor
    private func reload() async {
        guard !loading else { return }
        loading = true
        defer { loading = false }
        do {
            async let cameras = fetchCameraCount()
            async let lenses = fetchLensCount()
            summary = try await InventorySummary(cameras: cameras, lenses: lenses)
            message = ""
        } catch {
            if !Task.isCancelled { message = error.localizedDescription }
        }
    }
}

@main
struct ParallelInventorySummaryApp: App {
    var body: some Scene {
        WindowGroup { ParallelSummaryScreen() }
    }
}
