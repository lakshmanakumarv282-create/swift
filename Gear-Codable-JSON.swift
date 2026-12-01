import Foundation

struct Gear: Codable, Equatable {
    let name: String
    let quantity: Int
}

let gear = Gear(name: "50mm Lens", quantity: 2)
let encoder = JSONEncoder()
encoder.outputFormatting = [.sortedKeys]
let data = try encoder.encode(gear)
let restored = try JSONDecoder().decode(Gear.self, from: data)
print(String(decoding: data, as: UTF8.self))
print(restored == gear)
