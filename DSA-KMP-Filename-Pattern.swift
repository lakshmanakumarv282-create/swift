func matches(_ text: String, _ pattern: String) -> [Int] {
    let s = Array(text), p = Array(pattern)
    guard !p.isEmpty else { return Array(0...s.count) }
    var prefix = Array(repeating: 0, count: p.count)
    var j = 0
    for i in 1..<p.count {
        while j > 0 && p[i] != p[j] { j = prefix[j - 1] }
        if p[i] == p[j] { j += 1 }
        prefix[i] = j
    }
    var result: [Int] = []
    j = 0
    for i in s.indices {
        while j > 0 && s[i] != p[j] { j = prefix[j - 1] }
        if s[i] == p[j] { j += 1 }
        if j == p.count {
            result.append(i - j + 1)
            j = prefix[j - 1]
        }
    }
    return result
}
let result = matches("ABABABA", "ABA")
precondition(result == [0, 2, 4])
precondition(matches("RAW", "JPG").isEmpty)
print(result)
