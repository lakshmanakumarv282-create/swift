final class Node {
    let value: String
    weak var previous: Node?
    var next: Node?
    init(_ value: String) {
        self.value = value
    }
}
final class GearList {
    private(set) var head: Node?
    private(set) var tail: Node?
    func append(_ value: String) {
        let node = Node(value)
        node.previous = tail
        tail?.next = node
        if head == nil { head = node }
        tail = node
    }
    func removeFirst() -> String? {
        guard let node = head else { return nil }
        head = node.next
        head?.previous = nil
        node.next = nil
        if head == nil { tail = nil }
        return node.value
    }
    func reversedValues() -> [String] {
        var values: [String] = []
        var current = tail
        while let node = current {
            values.append(node.value)
            current = node.previous
        }
        return values
    }
}
let list = GearList()
list.append("Camera")
list.append("Lens")
list.append("Tripod")
precondition(list.removeFirst() == "Camera")
precondition(list.reversedValues() == ["Tripod", "Lens"])
print(list.reversedValues())
