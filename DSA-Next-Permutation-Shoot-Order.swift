func nextPermutation<T: Comparable>(_ values: inout [T]) -> Bool {
    guard values.count > 1 else { return false }
    var pivot = values.count - 2
    while pivot >= 0 && values[pivot] >= values[pivot + 1] { pivot -= 1 }
    guard pivot >= 0 else { return false }
    var successor = values.count - 1
    while values[successor] <= values[pivot] { successor -= 1 }
    values.swapAt(pivot, successor)
    values.replaceSubrange((pivot + 1)..<values.count, with: Array(values[(pivot + 1)...].reversed()))
    return true
}
var order = [1, 3, 2]
let advanced = nextPermutation(&order)
precondition(advanced && order == [2, 1, 3])
var last = [3, 2, 1]
precondition(!nextPermutation(&last))
print(order)
