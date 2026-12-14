struct MinHeap {
    private var values: [Int] = []
    mutating func insert(_ value: Int) {
        values.append(value)
        var index = values.count - 1
        while index > 0 {
            let parent = (index - 1) / 2
            guard values[index] < values[parent] else { break }
            values.swapAt(index, parent)
            index = parent
        }
    }
    mutating func removeMinimum() -> Int? {
        guard !values.isEmpty else { return nil }
        values.swapAt(0, values.count - 1)
        let minimum = values.removeLast()
        var index = 0
        while index < values.count {
            let left = index * 2 + 1
            let right = left + 1
            var smallest = index
            if left < values.count, values[left] < values[smallest] { smallest = left }
            if right < values.count, values[right] < values[smallest] { smallest = right }
            guard smallest != index else { break }
            values.swapAt(index, smallest)
            index = smallest
        }
        return minimum
    }
}
var heap = MinHeap()
for priority in [5, 2, 4, 1, 2] {
    heap.insert(priority)
}
var order: [Int] = []
while let priority = heap.removeMinimum() {
    order.append(priority)
}
precondition(order == [1, 2, 2, 4, 5])
print(order)
