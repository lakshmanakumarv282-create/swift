func longestPalindrome(_ text: String) -> String {
    let chars = Array(text)
    guard !chars.isEmpty else { return "" }
    var best = 0..<1
    func expand(_ left: Int, _ right: Int) -> Range<Int> {
        var l = left
        var r = right
        while l >= 0 && r < chars.count && chars[l] == chars[r] {
            l -= 1
            r += 1
        }
        return (l + 1)..<r
    }
    for i in chars.indices {
        for range in [expand(i, i), expand(i, i + 1)] {
            if range.count > best.count { best = range }
        }
    }
    return String(chars[best])
}
precondition(longestPalindrome("xracecary") == "racecar")
precondition(longestPalindrome("abba") == "abba")
precondition(longestPalindrome("").isEmpty)
print(longestPalindrome("levelshot"))
