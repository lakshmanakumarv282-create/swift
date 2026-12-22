struct RangeMinimum {
    private var levels: [[Int]]
    init(_ values: [Int]) {
        levels = [values]
        var width = 2
        while width <= values.count {
            let previous = levels[levels.count - 1]
            levels.append((0...(values.count - width)).map { min(previous[$0], previous[$0 + width / 2]) })
            width *= 2
        }
    }
    func query(_ left: Int, _ right: Int) -> Int? {
        guard left >= 0, right >= left, right < levels[0].count else { return nil }
        var k = 0
        while (1 << (k + 1)) <= right - left + 1 { k += 1 }
        return min(levels[k][left], levels[k][right - (1 << k) + 1])
    }
}
let readings = RangeMinimum([800, 400, 100, 200, 1600])
precondition(readings.query(1, 4) == 100)
precondition(readings.query(3, 3) == 200)
precondition(readings.query(0, 5) == nil)
print(readings.query(0, 2) ?? 0)
