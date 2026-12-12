import Foundation

struct CameraSettings: Codable, Equatable {
    let iso: Int
    let rawEnabled: Bool
}

let original = CameraSettings(iso: 400, rawEnabled: true)
let data = try JSONEncoder().encode(original)
let decoded = try JSONDecoder().decode(CameraSettings.self, from: data)
precondition(decoded == original)

let invalid = Data("{}".utf8)
do {
    _ = try JSONDecoder().decode(CameraSettings.self, from: invalid)
    preconditionFailure("Missing fields should fail")
} catch DecodingError.keyNotFound(_, _) {
    print("Missing field test passed")
} catch {
    preconditionFailure("Unexpected decoding error")
}
print("Round trip test passed")
