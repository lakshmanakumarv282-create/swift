struct Transfer {
    let from: Int
    let to: Int
    let cost: Int
}

func distances(count: Int, edges: [Transfer], start: Int) -> [Int?]? {
    guard count > 0, (0..<count).contains(start) else { return nil }
    precondition(edges.allSatisfy { (0..<count).contains($0.from) && (0..<count).contains($0.to) })
    var result = Array<Int?>(repeating: nil, count: count)
    result[start] = 0
    for pass in 0..<count {
        var changed = false
        for edge in edges {
            guard let source = result[edge.from] else { continue }
            let (candidate, overflow) = source.addingReportingOverflow(edge.cost)
            guard !overflow else { return nil }
            if result[edge.to].map({ candidate < $0 }) ?? true {
                if pass == count - 1 { return nil }
                result[edge.to] = candidate
                changed = true
            }
        }
        if !changed { break }
    }
    return result
}

let edges = [Transfer(from: 0, to: 1, cost: 5), Transfer(from: 1, to: 2, cost: -2)]
let result = distances(count: 4, edges: edges, start: 0)
precondition(result == [0, 5, 3, nil])
precondition(distances(count: 1, edges: [Transfer(from: 0, to: 0, cost: -1)], start: 0) == nil)
print(result ?? [])
