import Foundation

actor DebouncedEventChannel<Value: Sendable> {
    private let delay: Duration
    private var continuation: AsyncStream<Value>.Continuation?
    private var pendingTask: Task<Void, Never>?

    init(delay: Duration = .milliseconds(300)) {
        self.delay = delay
    }

    func events() -> AsyncStream<Value> {
        AsyncStream { continuation in
            self.continuation = continuation
            continuation.onTermination = { @Sendable _ in
                Task {
                    await self.cancelPendingEvent()
                }
            }
        }
    }

    func send(_ value: Value) {
        pendingTask?.cancel()
        pendingTask = Task {
            do {
                try await Task.sleep(for: delay)
                guard !Task.isCancelled else {
                    return
                }
                await publish(value)
            } catch {
                return
            }
        }
    }

    private func publish(_ value: Value) {
        continuation?.yield(value)
        pendingTask = nil
    }

    private func cancelPendingEvent() {
        pendingTask?.cancel()
        pendingTask = nil
        continuation?.finish()
        continuation = nil
    }
}

func observeSearchInput() async {
    let channel = DebouncedEventChannel<String>()
    let stream = await channel.events()
    let consumer = Task {
        for await query in stream {
            print(query)
        }
    }
    await channel.send("cam")
    await channel.send("camera")
    await channel.send("camera lens")
    try? await Task.sleep(for: .seconds(1))
    consumer.cancel()
}
