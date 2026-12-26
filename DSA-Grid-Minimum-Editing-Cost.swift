func minimumCost(_ grid: [[Int]]) -> Int? {
    guard let first = grid.first, !first.isEmpty,
          grid.allSatisfy({ $0.count == first.count }) else { return nil }
    var dp = first
    for j in dp.indices.dropFirst() {
        dp[j] += dp[j - 1]
    }
    for row in grid.dropFirst() {
        dp[0] += row[0]
        for j in dp.indices.dropFirst() {
            dp[j] = min(dp[j], dp[j - 1]) + row[j]
        }
    }
    return dp.last
}
precondition(minimumCost([[1, 3, 1], [1, 5, 1], [4, 2, 1]]) == 7)
precondition(minimumCost([[1], [2, 3]]) == nil)
print(minimumCost([[2, 4], [1, 3]]) ?? 0)
