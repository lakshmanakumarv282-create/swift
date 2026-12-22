func maximumRevenue(_ changes: [Int]) -> Int? {
    guard let first = changes.first else { return nil }
    var ending = first
    var best = first
    for change in changes.dropFirst() {
        ending = max(change, ending + change)
        best = max(best, ending)
    }
    return best
}
precondition(maximumRevenue([-4, 6, -2, 5, -9]) == 9)
precondition(maximumRevenue([-8, -2, -5]) == -2)
precondition(maximumRevenue([]) == nil)
print(maximumRevenue([200, -50, 300, -600, 100]) ?? 0)
