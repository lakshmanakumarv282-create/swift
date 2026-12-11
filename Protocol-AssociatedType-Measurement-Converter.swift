protocol MeasurementConverter {
    associatedtype Input
    associatedtype Output
    func convert(_ value: Input) -> Output
}

struct MillimetersToCentimeters: MeasurementConverter {
    func convert(_ value: Double) -> Double {
        value / 10
    }
}

struct BytesToLabel: MeasurementConverter {
    func convert(_ value: Int) -> String {
        String(value) + " bytes"
    }
}

func convertAll<C: MeasurementConverter>(_ values: [C.Input], using converter: C) -> [C.Output] {
    values.map { converter.convert($0) }
}

print(convertAll([35.0, 50.0, 85.0], using: MillimetersToCentimeters()))
print(convertAll([1024, 2048], using: BytesToLabel()))
