func rotatedSearch(_ values: [Int], target: Int) -> Int? {
    var low = 0
    var high = values.count - 1
    while low <= high {
        let mid = low + (high - low) / 2
        if values[mid] == target { return mid }
        if values[low] == values[mid] && values[mid] == values[high] {
            low += 1
            high -= 1
        } else if values[low] <= values[mid] {
            if values[low] <= target && target < values[mid] {
                high = mid - 1
            } else {
                low = mid + 1
            }
        } else if values[mid] < target && target <= values[high] {
            low = mid + 1
        } else {
            high = mid - 1
        }
    }
    return nil
}
precondition(rotatedSearch([4, 5, 6, 7, 0, 1, 2], target: 0) == 4)
precondition(rotatedSearch([], target: 1) == nil)
precondition(rotatedSearch([1, 1, 3, 1], target: 3) == 2)
print(rotatedSearch([30, 40, 10, 20], target: 10) ?? -1)
