func rotated<T>(_ grid: [[T]]) -> [[T]]? {
    guard let first = grid.first else { return [] }
    guard grid.allSatisfy({ $0.count == first.count }) else { return nil }
    return first.indices.map { column in
        grid.reversed().map { $0[column] }
    }
}
let result = rotated([[1, 2, 3], [4, 5, 6]])
precondition(result == [[4, 1], [5, 2], [6, 3]])
precondition(rotated([[1], [2, 3]]) == nil)
print(result ?? [])
