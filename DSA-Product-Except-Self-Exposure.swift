func productsExceptSelf(_ values: [Int]) -> [Int] {
    var result = Array(repeating: 1, count: values.count)
    var prefix = 1
    for i in values.indices {
        result[i] = prefix
        prefix *= values[i]
    }
    var suffix = 1
    for i in values.indices.reversed() {
        result[i] *= suffix
        suffix *= values[i]
    }
    return result
}
precondition(productsExceptSelf([1, 2, 3, 4]) == [24, 12, 8, 6])
precondition(productsExceptSelf([0, 2, 3]) == [6, 0, 0])
print(productsExceptSelf([2, 3, 5]))
