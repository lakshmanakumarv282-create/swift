indirect enum SearchTree {
    case empty
    case node(Int, SearchTree, SearchTree)
    func inserting(_ value: Int) -> SearchTree {
        switch self {
        case .empty:
            return .node(value, .empty, .empty)
        case let .node(key, left, right):
            if value < key { return .node(key, left.inserting(value), right) }
            if value > key { return .node(key, left, right.inserting(value)) }
            return self
        }
    }
    func contains(_ value: Int) -> Bool {
        switch self {
        case .empty: return false
        case let .node(key, left, right):
            if key == value { return true }
            return value < key ? left.contains(value) : right.contains(value)
        }
    }
    var sorted: [Int] {
        switch self {
        case .empty: return []
        case let .node(key, left, right):
            return left.sorted + [key] + right.sorted
        }
    }
}
var tree = SearchTree.empty
for serial in [40, 20, 60, 10, 30, 40] {
    tree = tree.inserting(serial)
}
precondition(tree.contains(30))
precondition(!tree.contains(50))
print(tree.sorted)
