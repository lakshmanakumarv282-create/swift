func firstMatch<T: Comparable>(_ values: [T], target: T) -> Int? {
    var low = 0
    var high = values.count
    while low < high {
        let middle = low + (high - low) / 2
        if values[middle] < target {
            low = middle + 1
        } else {
            high = middle
        }
    }
    guard low < values.count, values[low] == target else { return nil }
    return low
}
let focalLengths = [24, 35, 50, 50, 85, 135]
precondition(firstMatch(focalLengths, target: 50) == 2)
precondition(firstMatch(focalLengths, target: 70) == nil)
precondition(firstMatch([Int](), target: 1) == nil)
if let index = firstMatch(focalLengths, target: 50) {
    print("First matching index:", index)
}
