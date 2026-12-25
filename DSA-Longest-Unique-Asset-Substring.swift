func longestUnique(_ text: String) -> Int {
    var last: [Character: Int] = [:]
    var start = 0
    var best = 0
    for (index, character) in text.enumerated() {
        if let previous = last[character] {
            start = max(start, previous + 1)
        }
        last[character] = index
        best = max(best, index - start + 1)
    }
    return best
}
precondition(longestUnique("ABCADE") == 5)
precondition(longestUnique("") == 0)
print(longestUnique("LENSCASE"))
