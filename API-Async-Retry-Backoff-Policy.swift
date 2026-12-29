import Foundation

enum RequestFailure: Error {
    case temporary
    case permanent
}

struct RetryPolicy {
    let maximumAttempts: Int
    let baseDelayMilliseconds: UInt64

    func execute<Value>(
        operation: () async throws -> Value
    ) async throws -> Value {
        precondition(maximumAttempts > 0)

        var attempt = 0

        while true {
            try Task.checkCancellation()
            attempt += 1

            do {
                return try await operation()
            } catch {
                if attempt >= maximumAttempts || (error as? RequestFailure) == .permanent {
                    throw error
                }

                let delay = baseDelayMilliseconds * UInt64(attempt)
                try await Task.sleep(for: .milliseconds(Int64(delay)))
            }
        }
    }
}

actor RequestAttemptCounter {
    private var value = 0

    func next() -> Int {
        value += 1
        return value
    }
}

let retryCounter = RequestAttemptCounter()
let retryPolicy = RetryPolicy(maximumAttempts: 3, baseDelayMilliseconds: 100)

do {
    let result = try await retryPolicy.execute {
        let attempt = await retryCounter.next()
        if attempt < 3 {
            throw RequestFailure.temporary
        }
        return "Request completed on attempt \(attempt)"
    }
    print(result)
} catch {
    print(error)
}
