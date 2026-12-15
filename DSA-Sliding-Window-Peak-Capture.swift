func peakCapture(_ counts: [Int], window: Int) -> Int? {
    guard window > 0, window <= counts.count else { return nil }
    var sum = counts.prefix(window).reduce(0, +)
    var best = sum
    for index in window..<counts.count {
        sum += counts[index] - counts[index - window]
        best = max(best, sum)
    }
    return best
}
let captures = [4, 8, 2, 9, 7, 3]
precondition(peakCapture(captures, window: 3) == 18)
precondition(peakCapture([-5, -2, -3], window: 2) == -5)
precondition(peakCapture(captures, window: 0) == nil)
print(peakCapture(captures, window: 3) ?? 0)
