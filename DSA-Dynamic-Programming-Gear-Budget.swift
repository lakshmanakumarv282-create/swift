struct Gear {
    let cost: Int
    let value: Int
}

func bestValue(_ gear: [Gear], budget: Int) -> Int {
    precondition(budget >= 0 && gear.allSatisfy { $0.cost > 0 })
    var dp = Array(repeating: 0, count: budget + 1)
    for item in gear where item.cost <= budget {
        for amount in stride(from: budget, through: item.cost, by: -1) {
            dp[amount] = max(dp[amount], dp[amount - item.cost] + item.value)
        }
    }
    return dp[budget]
}

let gear = [Gear(cost: 3, value: 5), Gear(cost: 4, value: 7), Gear(cost: 2, value: 4)]
precondition(bestValue(gear, budget: 6) == 11)
precondition(bestValue(gear, budget: 0) == 0)
print(bestValue(gear, budget: 6))
