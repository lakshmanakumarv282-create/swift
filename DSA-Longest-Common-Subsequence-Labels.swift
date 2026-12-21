func commonLength(_ first: String, _ second: String) -> Int {
    let b = Array(second)
    var previous = Array(repeating: 0, count: b.count + 1)
    for x in first {
        var current = Array(repeating: 0, count: b.count + 1)
        for (j, y) in b.enumerated() {
            current[j + 1] = x == y ? previous[j] + 1 : max(previous[j + 1], current[j])
        }
        previous = current
    }
    return previous[b.count]
}

precondition(commonLength("camera", "cam") == 3)
precondition(commonLength("abc", "xyz") == 0)
precondition(commonLength("", "raw") == 0)
print(commonLength("portrait", "port"))
