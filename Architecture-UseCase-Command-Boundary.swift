import Foundation

protocol UseCase {
    associatedtype Input
    associatedtype Output
    func execute(_ input: Input) async throws -> Output
}

struct RentalQuoteInput: Sendable {
    let dailyRate: Decimal
    let numberOfDays: Int
    let insuranceSelected: Bool
}

struct RentalQuote: Sendable, Equatable {
    let subtotal: Decimal
    let insurance: Decimal
    let total: Decimal
}

enum RentalQuoteError: Error {
    case invalidDailyRate
    case invalidDuration
}

struct CalculateRentalQuote: UseCase {
    func execute(_ input: RentalQuoteInput) async throws -> RentalQuote {
        guard input.dailyRate >= 0 else {
            throw RentalQuoteError.invalidDailyRate
        }
        guard input.numberOfDays > 0 else {
            throw RentalQuoteError.invalidDuration
        }
        let subtotal = input.dailyRate * Decimal(input.numberOfDays)
        let insurance = input.insuranceSelected ? Decimal(input.numberOfDays) * 125 : 0
        return RentalQuote(subtotal: subtotal, insurance: insurance, total: subtotal + insurance)
    }
}

func createRentalQuote() async throws -> RentalQuote {
    let useCase = CalculateRentalQuote()
    return try await useCase.execute(
        RentalQuoteInput(dailyRate: 850, numberOfDays: 3, insuranceSelected: true)
    )
}
