func countingSort(_ values: [Int], maximum: Int) -> [Int] {
    precondition(maximum >= 0 && values.allSatisfy { (0...maximum).contains($0) })
    var counts = Array(repeating: 0, count: maximum + 1)
    for value in values { counts[value] += 1 }
    return counts.enumerated().flatMap { pair in Array(repeating: pair.offset, count: pair.element) }
}
let ranks = countingSort([4, 2, 1, 4, 0], maximum: 5)
precondition(ranks == [0, 1, 2, 4, 4])
precondition(countingSort([], maximum: 0).isEmpty)
print(ranks)
