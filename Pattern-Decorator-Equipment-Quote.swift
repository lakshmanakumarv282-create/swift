protocol Quote {
    var total: Int { get }
    var details: String { get }
}
struct BaseQuote: Quote {
    let total: Int
    let details: String
}
struct InsuranceQuote: Quote {
    let wrapped: any Quote
    var total: Int { wrapped.total + 200 }
    var details: String { wrapped.details + " + Insurance" }
}
struct DeliveryQuote: Quote {
    let wrapped: any Quote
    var total: Int { wrapped.total + 100 }
    var details: String { wrapped.details + " + Delivery" }
}
let base = BaseQuote(total: 1000, details: "Camera rental")
let quote = DeliveryQuote(wrapped: InsuranceQuote(wrapped: base))
precondition(quote.total == 1300)
print(quote.details, quote.total)
