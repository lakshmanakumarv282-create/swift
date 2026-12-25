struct Shoot {
    let start: Int
    let end: Int
    let profit: Int
}
func maximumProfit(_ shoots: [Shoot]) -> Int {
    let sorted = shoots.sorted { $0.end < $1.end }
    var best = Array(repeating: 0, count: sorted.count + 1)
    for (i, shoot) in sorted.enumerated() {
        var low = 0
        var high = i
        while low < high {
            let mid = low + (high - low) / 2
            if sorted[mid].end <= shoot.start {
                low = mid + 1
            } else {
                high = mid
            }
        }
        best[i + 1] = max(best[i], best[low] + shoot.profit)
    }
    return best.last ?? 0
}
let shoots = [Shoot(start: 1, end: 3, profit: 40), Shoot(start: 2, end: 5, profit: 60), Shoot(start: 3, end: 6, profit: 50)]
precondition(maximumProfit(shoots) == 90)
precondition(maximumProfit([]) == 0)
print(maximumProfit(shoots))
