func mergeSort<T: Comparable>(_ values: [T]) -> [T] {
    guard values.count > 1 else { return values }
    let middle = values.count / 2
    let left = mergeSort(Array(values[..<middle]))
    let right = mergeSort(Array(values[middle...]))
    var result: [T] = []
    var i = 0
    var j = 0
    while i < left.count && j < right.count {
        if left[i] <= right[j] {
            result.append(left[i])
            i += 1
        } else {
            result.append(right[j])
            j += 1
        }
    }
    result.append(contentsOf: left[i...])
    result.append(contentsOf: right[j...])
    return result
}
let readings = [800, 100, 400, 200, 400]
precondition(mergeSort(readings) == [100, 200, 400, 400, 800])
precondition(mergeSort([Int]()).isEmpty)
print(mergeSort(readings))
