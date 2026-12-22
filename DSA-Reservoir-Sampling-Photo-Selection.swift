func sample<T, R: RandomNumberGenerator>(_ items: [T], count: Int, using rng: inout R) -> [T] {
    guard count > 0 else { return [] }
    var reservoir = Array(items.prefix(count))
    for (index, item) in items.enumerated().dropFirst(count) {
        let slot = Int.random(in: 0...index, using: &rng)
        if slot < count { reservoir[slot] = item }
    }
    return reservoir
}
var rng = SystemRandomNumberGenerator()
let photos = Array(1...20)
let selected = sample(photos, count: 5, using: &rng)
precondition(selected.count == 5 && Set(selected).count == 5)
precondition(selected.allSatisfy { photos.contains($0) })
precondition(sample(photos, count: 30, using: &rng) == photos)
print(selected.sorted())
