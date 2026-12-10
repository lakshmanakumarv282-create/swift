import Foundation

func exportPhotos() async throws -> Int {
    var exported = 0
    for _ in 1...10 {
        try Task.checkCancellation()
        try await Task.sleep(nanoseconds: 100_000_000)
        exported += 1
    }
    return exported
}

let export = Task { try await exportPhotos() }
export.cancel()

do {
    print(try await export.value)
} catch is CancellationError {
    print("Export cancelled")
} catch {
    print(error)
}
