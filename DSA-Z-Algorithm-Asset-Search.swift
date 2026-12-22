func matches(_ pattern: String, in text: String) -> [Int] {
    let p = Array(pattern)
    guard !p.isEmpty else { return [] }
    let a: [Character?] = p.map { Optional($0) } + [nil] + text.map { Optional($0) }
    var z = Array(repeating: 0, count: a.count)
    var left = 0
    var right = 0
    for i in 1..<a.count {
        if i < right { z[i] = min(right - i, z[i - left]) }
        while i + z[i] < a.count && a[z[i]] == a[i + z[i]] { z[i] += 1 }
        if i + z[i] > right { left = i; right = i + z[i] }
    }
    return (p.count + 1..<a.count).filter { z[$0] == p.count }.map { $0 - p.count - 1 }
}
precondition(matches("ana", in: "banana") == [1, 3])
precondition(matches("raw", in: "").isEmpty)
print(matches("raw", in: "raw-jpg-raw"))
