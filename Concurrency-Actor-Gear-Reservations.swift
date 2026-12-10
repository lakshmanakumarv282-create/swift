actor GearReservations {
    private var available = 3

    func reserve() -> Bool {
        guard available > 0 else { return false }
        available -= 1
        return true
    }

    func remaining() -> Int { available }
}

let reservations = GearReservations()
async let first = reservations.reserve()
async let second = reservations.reserve()
async let third = reservations.reserve()
async let fourth = reservations.reserve()
let results = await [first, second, third, fourth]
print(results.filter { $0 }.count)
print(await reservations.remaining())
