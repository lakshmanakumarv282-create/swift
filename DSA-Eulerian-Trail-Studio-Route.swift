func trail(_ edges: [(Int, Int)], start: Int) -> [Int]? {
    var graph: [Int: [(Int, Int)]] = [:]
    for (id, edge) in edges.enumerated() {
        graph[edge.0, default: []].append((edge.1, id))
        graph[edge.1, default: []].append((edge.0, id))
    }
    let odd = graph.filter { $0.value.count % 2 != 0 }.map { $0.key }
    guard odd.isEmpty || (odd.count == 2 && odd.contains(start)) else { return nil }
    var used = Set<Int>()
    var stack = [start]
    var route: [Int] = []
    while let node = stack.last {
        if let edge = graph[node]?.popLast() {
            if used.insert(edge.1).inserted { stack.append(edge.0) }
        } else {
            route.append(stack.removeLast())
        }
    }
    return used.count == edges.count ? Array(route.reversed()) : nil
}
let route = trail([(0, 1), (1, 2), (2, 0), (0, 3)], start: 0)
precondition(route?.count == 5 && route?.last == 3)
precondition(trail([(0, 1), (2, 3)], start: 0) == nil)
print(route ?? [])
