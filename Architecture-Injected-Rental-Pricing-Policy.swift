protocol PricingPolicy {
    func total(days: Int, dailyRate: Int) -> Int
}

struct StandardPricing: PricingPolicy {
    func total(days: Int, dailyRate: Int) -> Int {
        days * dailyRate
    }
}

struct WeeklyPricing: PricingPolicy {
    func total(days: Int, dailyRate: Int) -> Int {
        let subtotal = days * dailyRate
        return days >= 7 ? subtotal * 80 / 100 : subtotal
    }
}

struct RentalQuote<Policy: PricingPolicy> {
    let policy: Policy

    func quote(days: Int, dailyRate: Int) -> Int? {
        guard days > 0, dailyRate >= 0 else { return nil }
        return policy.total(days: days, dailyRate: dailyRate)
    }
}

let standard = RentalQuote(policy: StandardPricing())
let weekly = RentalQuote(policy: WeeklyPricing())
print(standard.quote(days: 7, dailyRate: 500) ?? 0)
print(weekly.quote(days: 7, dailyRate: 500) ?? 0)
