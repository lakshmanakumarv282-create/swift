func shortestRoute(in graph: [String: [String]], from start: String, to goal: String) -> [String]? {
    var queue = [start]
    var visited: Set<String> = [start]
    var parents: [String: String] = [:]
    var index = 0
    while index < queue.count {
        let current = queue[index]
        index += 1
        if current == goal {
            var route = [current]
            var node = current
            while let parent = parents[node] {
                route.append(parent)
                node = parent
            }
            return Array(route.reversed())
        }
        for neighbor in graph[current, default: []] {
            if visited.insert(neighbor).inserted {
                parents[neighbor] = current
                queue.append(neighbor)
            }
        }
    }
    return nil
}
let studio = ["Entrance": ["Storage", "Office"], "Storage": ["Entrance", "Set"], "Office": ["Entrance"], "Set": ["Storage"]]
precondition(shortestRoute(in: studio, from: "Entrance", to: "Set") == ["Entrance", "Storage", "Set"])
precondition(shortestRoute(in: studio, from: "Set", to: "Roof") == nil)
print(shortestRoute(in: studio, from: "Entrance", to: "Set") ?? [])
