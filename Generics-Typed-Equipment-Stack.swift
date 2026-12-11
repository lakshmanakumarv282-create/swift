struct Stack<Element> {
    private var items: [Element] = []

    mutating func push(_ item: Element) {
        items.append(item)
    }

    mutating func pop() -> Element? {
        items.popLast()
    }

    var count: Int { items.count }
}

var lenses = Stack<String>()
lenses.push("35mm")
lenses.push("85mm")
print(lenses.pop() ?? "Empty")
print(lenses.count)

var batteries = Stack<Int>()
batteries.push(100)
print(batteries.pop() ?? 0)
