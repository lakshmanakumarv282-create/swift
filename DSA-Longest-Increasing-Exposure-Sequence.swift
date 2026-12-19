func increasingLength(_ values: [Int]) -> Int {
    var tails: [Int] = []
    for value in values {
        var low = 0
        var high = tails.count
        while low < high {
            let mid = low + (high - low) / 2
            if tails[mid] < value {
                low = mid + 1
            } else {
                high = mid
            }
        }
        if low == tails.count {
            tails.append(value)
        } else {
            tails[low] = value
        }
    }
    return tails.count
}
let result = increasingLength([10, 9, 2, 5, 3, 7, 101, 18])
precondition(result == 4)
precondition(increasingLength([5, 5, 5]) == 1)
precondition(increasingLength([]) == 0)
print(result)
