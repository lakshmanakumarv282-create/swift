struct RangeMaximum {
    private var tree: [Int]
    private let size: Int

    init(_ values: [Int]) {
        var capacity = 1
        while capacity < values.count { capacity *= 2 }
        size = capacity
        tree = Array(repeating: Int.min, count: capacity * 2)
        for (i, value) in values.enumerated() { tree[capacity + i] = value }
        for i in stride(from: capacity - 1, through: 1, by: -1) {
            tree[i] = max(tree[i * 2], tree[i * 2 + 1])
        }
    }

    mutating func update(_ index: Int, to value: Int) {
        precondition(index >= 0 && index < size)
        var i = size + index
        tree[i] = value
        while i > 1 {
            i /= 2
            tree[i] = max(tree[i * 2], tree[i * 2 + 1])
        }
    }

    func maximum(_ range: Range<Int>) -> Int {
        precondition(range.lowerBound >= 0 && range.upperBound <= size)
        var l = range.lowerBound + size
        var r = range.upperBound + size
        var result = Int.min
        while l < r {
            if l % 2 == 1 { result = max(result, tree[l]); l += 1 }
            if r % 2 == 1 { r -= 1; result = max(result, tree[r]) }
            l /= 2
            r /= 2
        }
        return result
    }
}

var readings = RangeMaximum([4, 8, 2, 6])
precondition(readings.maximum(1..<4) == 8)
readings.update(2, to: 12)
precondition(readings.maximum(1..<4) == 12)
print(readings.maximum(0..<4))
