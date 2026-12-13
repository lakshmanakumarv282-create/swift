final class Availability {
    private var observers: [Int: (Bool) -> Void] = [:]
    private var nextID = 0
    private(set) var available = true
    func subscribe(_ observer: @escaping (Bool) -> Void) -> Int {
        nextID += 1
        observers[nextID] = observer
        return nextID
    }
    func unsubscribe(_ id: Int) {
        observers.removeValue(forKey: id)
    }
    func update(_ value: Bool) {
        guard available != value else { return }
        available = value
        let callbacks = Array(observers.values)
        for callback in callbacks { callback(value) }
    }
}
let gear = Availability()
let id = gear.subscribe { print("Available:", $0) }
gear.update(false)
gear.unsubscribe(id)
gear.update(true)
