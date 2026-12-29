import Foundation

struct ThumbnailJob: Sendable {
    let identifier: Int
    let source: Data
}

struct ThumbnailResult: Sendable {
    let identifier: Int
    let byteCount: Int
}

func processThumbnail(_ job: ThumbnailJob) async throws -> ThumbnailResult {
    try Task.checkCancellation()
    await Task.yield()
    try Task.checkCancellation()

    return ThumbnailResult(
        identifier: job.identifier,
        byteCount: job.source.count
    )
}

func processThumbnails(_ jobs: [ThumbnailJob]) async throws -> [ThumbnailResult] {
    try await withThrowingTaskGroup(of: ThumbnailResult.self) { group in
        for job in jobs {
            group.addTask {
                try await processThumbnail(job)
            }
        }

        var results: [ThumbnailResult] = []

        for try await result in group {
            results.append(result)
        }

        return results.sorted { $0.identifier < $1.identifier }
    }
}

let thumbnailJobs = (1...4).map {
    ThumbnailJob(identifier: $0, source: Data(repeating: UInt8($0), count: $0 * 128))
}

do {
    let results = try await processThumbnails(thumbnailJobs)
    precondition(results.count == 4)
    print(results.map(\.byteCount))
} catch {
    print(error)
}
