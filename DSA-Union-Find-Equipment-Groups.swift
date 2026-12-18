struct EquipmentGroups {
    private var parent: [Int]
    private var size: [Int]

    init(count: Int) {
        precondition(count >= 0)
        parent = Array(0..<count)
        size = Array(repeating: 1, count: count)
    }

    mutating func find(_ item: Int) -> Int {
        precondition(parent.indices.contains(item))
        var root = item
        while parent[root] != root {
            root = parent[root]
        }
        var current = item
        while parent[current] != current {
            let next = parent[current]
            parent[current] = root
            current = next
        }
        return root
    }

    mutating func union(_ first: Int, _ second: Int) {
        var a = find(first)
        var b = find(second)
        guard a != b else { return }
        if size[a] < size[b] {
            swap(&a, &b)
        }
        parent[b] = a
        size[a] += size[b]
    }

    mutating func connected(_ first: Int, _ second: Int) -> Bool {
        let a = find(first)
        let b = find(second)
        return a == b
    }
}

var groups = EquipmentGroups(count: 5)
groups.union(0, 1)
groups.union(1, 2)
groups.union(3, 4)
let firstGroup = groups.connected(0, 2)
let separateGroups = groups.connected(0, 4)
precondition(firstGroup && !separateGroups)
print("Same group:", firstGroup)
print("Different groups:", !separateGroups)
