struct ThumbnailCache<Key: Hashable, Value> {
    let capacity: Int
    private var values: [Key: Value] = [:]
    private var order: [Key] = []
    init(capacity: Int) {
        precondition(capacity > 0)
        self.capacity = capacity
    }
    mutating func get(_ key: Key) -> Value? {
        guard let value = values[key] else { return nil }
        order.removeAll { $0 == key }
        order.append(key)
        return value
    }
    mutating func put(_ key: Key, value: Value) {
        order.removeAll { $0 == key }
        values[key] = value
        order.append(key)
        if order.count > capacity {
            values.removeValue(forKey: order.removeFirst())
        }
    }
}
var cache = ThumbnailCache<String, Int>(capacity: 2)
cache.put("A", value: 10)
cache.put("B", value: 20)
precondition(cache.get("A") == 10)
cache.put("C", value: 30)
precondition(cache.get("B") == nil)
print(cache.get("C") ?? 0)
