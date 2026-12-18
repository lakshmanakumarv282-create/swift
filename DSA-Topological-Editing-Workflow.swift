func workflowOrder(_ dependencies: [String: [String]]) -> [String]? {
    var nodes = Set(dependencies.keys)
    for prerequisites in dependencies.values {
        nodes.formUnion(prerequisites)
    }

    var indegree = Dictionary(uniqueKeysWithValues: nodes.map { ($0, 0) })
    var outgoing: [String: [String]] = [:]
    for (task, prerequisites) in dependencies {
        for prerequisite in Set(prerequisites) {
            indegree[task, default: 0] += 1
            outgoing[prerequisite, default: []].append(task)
        }
    }

    var queue = nodes.filter { indegree[$0] == 0 }.sorted()
    var order: [String] = []
    var index = 0
    while index < queue.count {
        let task = queue[index]
        index += 1
        order.append(task)
        for next in outgoing[task, default: []].sorted() {
            indegree[next, default: 0] -= 1
            if indegree[next] == 0 {
                queue.append(next)
            }
        }
    }

    return order.count == nodes.count ? order : nil
}

let dependencies = [
    "Export": ["Color Grade", "Retouch"],
    "Color Grade": ["Import"],
    "Retouch": ["Import"]
]
let order = workflowOrder(dependencies)
precondition(order == ["Import", "Color Grade", "Retouch", "Export"])
precondition(workflowOrder(["A": ["B"], "B": ["A"]]) == nil)
print(order ?? [])
