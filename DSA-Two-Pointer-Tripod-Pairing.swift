func maximumPairs(_ weights: [Int], capacity: Int) -> Int {
    let sorted = weights.sorted()
    guard sorted.count > 1 else { return 0 }
    var left = 0
    var right = sorted.count - 1
    var pairs = 0
    while left < right {
        let (total, overflow) = sorted[left].addingReportingOverflow(sorted[right])
        if !overflow && total <= capacity {
            pairs += 1
            left += 1
        }
        right -= 1
    }
    return pairs
}
let weights = [2, 5, 3, 4, 1, 6]
precondition(maximumPairs(weights, capacity: 7) == 3)
precondition(maximumPairs([4, 5, 6], capacity: 7) == 0)
precondition(maximumPairs([], capacity: 7) == 0)
print(maximumPairs(weights, capacity: 7))
