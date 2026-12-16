func scheduleCount(days: Int) -> Int {
    precondition((0...50).contains(days))
    var memo: [Int: Int] = [0: 1, 1: 1]
    func count(_ remaining: Int) -> Int {
        if let cached = memo[remaining] {
            return cached
        }
        let result = count(remaining - 1) + count(remaining - 2)
        memo[remaining] = result
        return result
    }
    return count(days)
}

precondition(scheduleCount(days: 0) == 1)
precondition(scheduleCount(days: 5) == 8)
print(scheduleCount(days: 10))
