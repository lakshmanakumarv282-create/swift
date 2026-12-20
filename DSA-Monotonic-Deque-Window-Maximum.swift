func windowMaximums(_ values: [Int], width: Int) -> [Int] {
    guard width > 0 && width <= values.count else { return [] }
    var deque: [Int] = []
    var head = 0
    var result: [Int] = []
    for i in values.indices {
        while head < deque.count && deque[head] <= i - width { head += 1 }
        while head < deque.count, let last = deque.last, values[last] <= values[i] {
            deque.removeLast()
        }
        deque.append(i)
        if i >= width - 1 { result.append(values[deque[head]]) }
    }
    return result
}

let result = windowMaximums([2, 5, 1, 4, 7, 3], width: 3)
precondition(result == [5, 5, 7, 7])
precondition(windowMaximums([], width: 1).isEmpty)
print(result)
