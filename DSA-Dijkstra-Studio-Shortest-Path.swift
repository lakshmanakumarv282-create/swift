struct Edge {
    let destination: String
    let cost: Int
}

func shortestDistances(graph: [String: [Edge]], from start: String) -> [String: Int] {
    precondition(graph.values.joined().allSatisfy { $0.cost >= 0 })
    var distances = [start: 0]
    var visited = Set<String>()

    while let current = distances.filter({ !visited.contains($0.key) }).min(by: { $0.value < $1.value }) {
        visited.insert(current.key)

        for edge in graph[current.key, default: []] {
            let (candidate, overflow) = current.value.addingReportingOverflow(edge.cost)
            if !overflow && (distances[edge.destination].map { candidate < $0 } ?? true) {
                distances[edge.destination] = candidate
            }
        }
    }

    return distances
}

let graph: [String: [Edge]] = [
    "Studio A": [Edge(destination: "Studio B", cost: 4), Edge(destination: "Studio C", cost: 1)],
    "Studio C": [Edge(destination: "Studio B", cost: 2)],
    "Studio B": [Edge(destination: "Studio D", cost: 3)]
]

let distances = shortestDistances(graph: graph, from: "Studio A")
precondition(distances["Studio B"] == 3)
precondition(distances["Studio D"] == 6)
precondition(distances["Studio E"] == nil)
for name in distances.keys.sorted() {
    print(name, distances[name, default: 0])
}
