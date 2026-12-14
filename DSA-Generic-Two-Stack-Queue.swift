struct Queue<Element> {
    private var incoming: [Element] = []
    private var outgoing: [Element] = []
    mutating func enqueue(_ value: Element) {
        incoming.append(value)
    }
    mutating func dequeue() -> Element? {
        if outgoing.isEmpty {
            outgoing = Array(incoming.reversed())
            incoming.removeAll()
        }
        return outgoing.popLast()
    }
}
var queue = Queue<String>()
queue.enqueue("Camera")
queue.enqueue("Lens")
precondition(queue.dequeue() == "Camera")
queue.enqueue("Tripod")
while let item = queue.dequeue() {
    print(item)
}
precondition(queue.dequeue() == nil)
