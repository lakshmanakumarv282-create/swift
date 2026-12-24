func runs(_ text: String) -> [(Character, Int)] {
    var result: [(Character, Int)] = []
    for character in text {
        if let last = result.last, last.0 == character {
            result[result.count - 1].1 += 1
        } else {
            result.append((character, 1))
        }
    }
    return result
}
let encoded = runs("AAABBCCCC")
precondition(encoded.map { $0.1 } == [3, 2, 4])
precondition(runs("").isEmpty)
print(encoded.map { "\($0.0)\($0.1)" }.joined())
