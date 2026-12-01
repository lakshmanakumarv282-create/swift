import Observation

@Observable
final class CounterState {
    private(set) var count = 0

    func increment() {
        count += 1
    }

    func reset() {
        count = 0
    }
}

let state = CounterState()
withObservationTracking {
    print("Initial count: \(state.count)")
} onChange: {
    print("State changed")
}
state.increment()
print(state.count)
state.reset()
print(state.count)
