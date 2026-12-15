func quickSort<T: Comparable>(_ values: [T]) -> [T] {
    guard values.count > 1 else { return values }
    let pivot = values[values.count / 2]
    let smaller = values.filter { $0 < pivot }
    let equal = values.filter { $0 == pivot }
    let larger = values.filter { $0 > pivot }
    return quickSort(smaller) + equal + quickSort(larger)
}
let prices = [9000, 4500, 12000, 4500, 7000]
precondition(quickSort(prices) == prices.sorted())
precondition(quickSort([5, 5, 5]) == [5, 5, 5])
precondition(quickSort([Int]()).isEmpty)
print(quickSort(prices))
