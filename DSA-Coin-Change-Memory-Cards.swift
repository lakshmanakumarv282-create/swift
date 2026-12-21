func minimumCards(capacities: [Int], target: Int) -> Int? {
    guard target >= 0 else { return nil }
    var dp = Array<Int?>(repeating: nil, count: target + 1)
    dp[0] = 0
    for amount in 0...target {
        for card in capacities where card > 0 && card <= amount {
            if let previous = dp[amount - card] {
                dp[amount] = min(dp[amount] ?? Int.max, previous + 1)
            }
        }
    }
    return dp[target]
}

precondition(minimumCards(capacities: [1, 4, 6], target: 8) == 2)
precondition(minimumCards(capacities: [4, 6], target: 3) == nil)
print(minimumCards(capacities: [8, 16, 32], target: 48) ?? 0)
