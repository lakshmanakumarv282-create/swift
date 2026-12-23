func majority<T: Equatable>(_ values: [T]) -> T? {
    var candidate: T?
    var balance = 0
    for value in values {
        if balance == 0 { candidate = value }
        balance += candidate == value ? 1 : -1
    }
    guard let winner = candidate else { return nil }
    return values.filter { $0 == winner }.count > values.count / 2 ? winner : nil
}
let brands = ["Sony", "Canon", "Sony", "Nikon", "Sony"]
precondition(majority(brands) == "Sony")
precondition(majority([1, 2, 3]) == nil)
print(majority(brands) ?? "None")
