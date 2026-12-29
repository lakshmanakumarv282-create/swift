import Testing

struct RentalPriceCase: Sendable {
    let dailyRate: Double
    let days: Int
    let expectedTotal: Double
}

func rentalTotal(dailyRate: Double, days: Int) -> Double? {
    guard dailyRate >= 0, days > 0 else {
        return nil
    }

    return dailyRate * Double(days)
}

@Suite("Rental pricing")
struct RentalPricingTests {
    @Test(
        "Calculates valid rental totals",
        arguments: [
            RentalPriceCase(dailyRate: 100, days: 1, expectedTotal: 100),
            RentalPriceCase(dailyRate: 250, days: 3, expectedTotal: 750),
            RentalPriceCase(dailyRate: 0, days: 2, expectedTotal: 0)
        ]
    )
    func calculatesExpectedTotal(_ testCase: RentalPriceCase) {
        #expect(
            rentalTotal(dailyRate: testCase.dailyRate, days: testCase.days)
                == testCase.expectedTotal
        )
    }

    @Test("Rejects invalid rental inputs")
    func rejectsInvalidInputs() {
        #expect(rentalTotal(dailyRate: -10, days: 2) == nil)
        #expect(rentalTotal(dailyRate: 100, days: 0) == nil)
    }
}
