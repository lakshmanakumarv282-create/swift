import Foundation

struct GearMeasurement: Sendable {
    let name: String
    let weightInGrams: Int
}

func normalizedMeasurement(_ measurement: GearMeasurement) async -> String {
    await Task.yield()
    return "\(measurement.name): \(measurement.weightInGrams) g"
}

func processMeasurements(_ measurements: [GearMeasurement]) async -> [String] {
    await withTaskGroup(of: (Int, String).self) { group in
        for (index, measurement) in measurements.enumerated() {
            group.addTask {
                let result = await normalizedMeasurement(measurement)
                return (index, result)
            }
        }

        var results: [(Int, String)] = []
        for await result in group {
            results.append(result)
        }
        return results.sorted { $0.0 < $1.0 }.map { $0.1 }
    }
}

let measurements = [
    GearMeasurement(name: "Camera Body", weightInGrams: 680),
    GearMeasurement(name: "Prime Lens", weightInGrams: 320),
    GearMeasurement(name: "Tripod", weightInGrams: 1450)
]

Task {
    let results = await processMeasurements(measurements)
    precondition(results.count == 3)
    precondition(results[0].contains("Camera Body"))
}
