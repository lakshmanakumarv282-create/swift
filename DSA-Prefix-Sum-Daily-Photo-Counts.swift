struct PhotoTotals {
    private let prefix: [Int]

    init(_ counts: [Int]) {
        var sums = [0]
        for count in counts {
            sums.append(sums[sums.count - 1] + count)
        }
        prefix = sums
    }

    func total(from start: Int, through end: Int) -> Int? {
        guard start >= 0, end >= start, end < prefix.count - 1 else {
            return nil
        }
        return prefix[end + 1] - prefix[start]
    }
}

let totals = PhotoTotals([12, 8, 15, 5, 10])
precondition(totals.total(from: 1, through: 3) == 28)
precondition(totals.total(from: 0, through: 4) == 50)
precondition(totals.total(from: -1, through: 2) == nil)
print(totals.total(from: 1, through: 3) ?? 0)
