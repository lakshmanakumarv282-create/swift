import Foundation

@MainActor
final class UploadProgress {
    private(set) var completed = 0

    func advance() {
        completed += 1
    }
}

let progress = UploadProgress()
let worker = Task.detached {
    for _ in 1...5 {
        await progress.advance()
    }
}
await worker.value
print(progress.completed)
