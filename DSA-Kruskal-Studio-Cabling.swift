struct Cable {
    let a: Int
    let b: Int
    let cost: Int
}

func minimumCost(nodes: Int, cables: [Cable]) -> Int? {
    guard nodes > 0 else { return nil }
    var parent = Array(0..<nodes)
    func root(_ node: Int) -> Int {
        var i = node
        while parent[i] != i { i = parent[i] }
        return i
    }
    var total = 0
    var used = 0
    for cable in cables.sorted(by: { $0.cost < $1.cost }) {
        guard parent.indices.contains(cable.a), parent.indices.contains(cable.b) else { return nil }
        let a = root(cable.a)
        let b = root(cable.b)
        if a != b {
            parent[a] = b
            total += cable.cost
            used += 1
        }
    }
    return used == nodes - 1 ? total : nil
}

let cables = [Cable(a: 0, b: 1, cost: 4), Cable(a: 1, b: 2, cost: 2), Cable(a: 0, b: 2, cost: 9)]
precondition(minimumCost(nodes: 3, cables: cables) == 6)
precondition(minimumCost(nodes: 4, cables: cables) == nil)
print(minimumCost(nodes: 3, cables: cables) ?? 0)
