import Foundation

func batteryReadings() -> AsyncStream<Int> {
    AsyncStream { continuation in
        for level in [100, 85, 70, 55, 40] {
            continuation.yield(level)
        }
        continuation.finish()
    }
}

for await level in batteryReadings() {
    print("Battery: \(level)%")
}
