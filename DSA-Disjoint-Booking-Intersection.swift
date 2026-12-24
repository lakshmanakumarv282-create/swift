struct Booking {
    let start: Int
    let end: Int
}
func intersections(_ a: [Booking], _ b: [Booking]) -> [Booking] {
    var i = 0
    var j = 0
    var result: [Booking] = []
    while i < a.count && j < b.count {
        let start = max(a[i].start, b[j].start)
        let end = min(a[i].end, b[j].end)
        if start < end { result.append(Booking(start: start, end: end)) }
        if a[i].end < b[j].end { i += 1 } else { j += 1 }
    }
    return result
}
let overlap = intersections([Booking(start: 1, end: 5)], [Booking(start: 3, end: 7)])
precondition(overlap.count == 1 && overlap.first?.start == 3 && overlap.first?.end == 5)
print(overlap)
