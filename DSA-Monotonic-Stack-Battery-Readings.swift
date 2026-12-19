func nextHigher(_ values: [Int]) -> [Int?] {
    var result = Array<Int?>(repeating: nil, count: values.count)
    var stack: [Int] = []
    for i in values.indices {
        while let last = stack.last, values[last] < values[i] {
            result[last] = i
            stack.removeLast()
        }
        stack.append(i)
    }
    return result
}
let result = nextHigher([40, 35, 50, 45, 60])
precondition(result == [2, 2, 4, 4, nil])
precondition(nextHigher([]).isEmpty)
print(result.map { $0.map(String.init) ?? "None" })
