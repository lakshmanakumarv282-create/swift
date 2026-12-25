func countRanges(_ values: [Int], target: Int) -> Int {
    var frequencies = [0: 1]
    var sum = 0
    var count = 0
    for value in values {
        sum += value
        count += frequencies[sum - target, default: 0]
        frequencies[sum, default: 0] += 1
    }
    return count
}
precondition(countRanges([1, 2, 1, 2], target: 3) == 3)
precondition(countRanges([0, 0], target: 0) == 3)
print(countRanges([5, -2, 3, 2], target: 5))
