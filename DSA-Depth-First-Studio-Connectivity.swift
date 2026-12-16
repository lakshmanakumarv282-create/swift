func reachableRooms(_ graph: [String: [String]], start: String) -> [String] {
    var visited = Set<String>()
    var order: [String] = []
    func visit(_ room: String) {
        guard visited.insert(room).inserted else { return }
        order.append(room)
        for neighbor in graph[room, default: []] {
            visit(neighbor)
        }
    }
    visit(start)
    return order
}

let rooms = ["A": ["B", "C"], "B": ["A", "D"], "C": ["A"], "D": ["B"]]
precondition(reachableRooms(rooms, start: "A") == ["A", "B", "D", "C"])
precondition(reachableRooms(rooms, start: "E") == ["E"])
print(reachableRooms(rooms, start: "A"))
