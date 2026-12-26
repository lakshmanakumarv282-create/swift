func matches(_ text: String, pattern: String) -> [Int] {
    let a = Array(text.utf8)
    let b = Array(pattern.utf8)
    let m = b.count
    guard m > 0, m <= a.count else { return [] }
    let base = 257
    let mod = 10007
    var power = 1
    var target = 0
    var hash = 0
    for i in 0..<m {
        if i > 0 { power = power * base % mod }
        target = (target * base + Int(b[i])) % mod
        hash = (hash * base + Int(a[i])) % mod
    }
    var result: [Int] = []
    for i in 0...(a.count - m) {
        if hash == target && a[i..<(i + m)].elementsEqual(b) {
            result.append(i)
        }
        if i + m < a.count {
            hash = (hash - Int(a[i]) * power % mod + mod) % mod
            hash = (hash * base + Int(a[i + m])) % mod
        }
    }
    return result
}
precondition(matches("ABABABA", pattern: "ABA") == [0, 2, 4])
precondition(matches("A", pattern: "AB").isEmpty)
print(matches("CAM12CAM12", pattern: "CAM"))
