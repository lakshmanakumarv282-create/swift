struct Fenwick {
    private var tree: [Int]
    init(count: Int) {
        precondition(count >= 0)
        tree = Array(repeating: 0, count: count + 1)
    }
    mutating func add(at index: Int, delta: Int) {
        precondition(index >= 0 && index < tree.count - 1)
        var i = index + 1
        while i < tree.count {
            tree[i] += delta
            i += i & -i
        }
    }
    func prefix(_ end: Int) -> Int {
        precondition(end >= 0 && end < tree.count)
        var i = end
        var total = 0
        while i > 0 {
            total += tree[i]
            i -= i & -i
        }
        return total
    }
}
var counts = Fenwick(count: 4)
for (i, value) in [10, 20, 30, 40].enumerated() {
    counts.add(at: i, delta: value)
}
counts.add(at: 1, delta: 5)
let total = counts.prefix(3) - counts.prefix(1)
precondition(total == 55)
print(total)
