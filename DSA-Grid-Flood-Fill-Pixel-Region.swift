func fill(_ image: [[Int]], row: Int, column: Int, color: Int) -> [[Int]] {
    var grid = image
    guard grid.indices.contains(row), grid[row].indices.contains(column) else { return grid }
    let original = grid[row][column]
    guard original != color else { return grid }
    var stack = [(row, column)]
    grid[row][column] = color
    while let (r, c) = stack.popLast() {
        for (nr, nc) in [(r + 1, c), (r - 1, c), (r, c + 1), (r, c - 1)] {
            if grid.indices.contains(nr), grid[nr].indices.contains(nc), grid[nr][nc] == original {
                grid[nr][nc] = color
                stack.append((nr, nc))
            }
        }
    }
    return grid
}
let result = fill([[1, 1, 0], [1, 0, 1]], row: 0, column: 0, color: 2)
precondition(result == [[2, 2, 0], [2, 0, 1]])
print(result)
