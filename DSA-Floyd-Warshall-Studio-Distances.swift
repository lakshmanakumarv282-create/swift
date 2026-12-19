func allPairs(_ input: [[Int?]]) -> [[Int?]] {
    let n = input.count
    precondition(input.allSatisfy { $0.count == n })
    var d = input
    for i in 0..<n { d[i][i] = 0 }
    for k in 0..<n {
        for i in 0..<n {
            for j in 0..<n {
                guard let a = d[i][k], let b = d[k][j] else { continue }
                let (candidate, overflow) = a.addingReportingOverflow(b)
                if !overflow && (d[i][j].map { candidate < $0 } ?? true) {
                    d[i][j] = candidate
                }
            }
        }
    }
    return d
}
let graph: [[Int?]] = [[0, 4, nil], [nil, 0, 3], [2, nil, 0]]
let result = allPairs(graph)
precondition(result[0][2] == 7)
precondition(result[2][1] == 6)
print(result)
