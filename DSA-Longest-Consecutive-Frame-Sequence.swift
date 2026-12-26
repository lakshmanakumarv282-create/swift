func longestSequence(_ frames: [Int]) -> Int {
    let unique = Set(frames)
    var best = 0
    for frame in unique {
        if frame != Int.min && unique.contains(frame - 1) { continue }
        var current = frame
        var length = 1
        while current != Int.max && unique.contains(current + 1) {
            current += 1
            length += 1
        }
        best = max(best, length)
    }
    return best
}
precondition(longestSequence([100, 4, 200, 1, 3, 2, 2]) == 4)
precondition(longestSequence([]) == 0)
print(longestSequence([8, 6, 7, 10, 9]))
