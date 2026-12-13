struct LegacyMeter {
    func readMillilux() -> Int { 12500 }
}
protocol LightMeter {
    func readLux() -> Double
}
struct MeterAdapter: LightMeter {
    let legacy: LegacyMeter
    func readLux() -> Double {
        Double(legacy.readMillilux()) / 1000
    }
}
func displayReading(_ meter: any LightMeter) {
    print("Lux:", meter.readLux())
}
let adapter = MeterAdapter(legacy: LegacyMeter())
precondition(adapter.readLux() == 12.5)
displayReading(adapter)
