struct Booking: Equatable {
    let start: Int
    let end: Int
}

func merge(_ bookings: [Booking]) -> [Booking] {
    var result: [Booking] = []
    for booking in bookings.filter({ $0.start < $0.end }).sorted(by: { $0.start < $1.start }) {
        if let last = result.last, booking.start <= last.end {
            result[result.count - 1] = Booking(start: last.start, end: max(last.end, booking.end))
        } else {
            result.append(booking)
        }
    }
    return result
}

let result = merge([Booking(start: 10, end: 12), Booking(start: 9, end: 11), Booking(start: 14, end: 16)])
precondition(result == [Booking(start: 9, end: 12), Booking(start: 14, end: 16)])
precondition(merge([]).isEmpty)
for booking in result { print(booking.start, booking.end) }
