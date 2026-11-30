protocol PaymentMethod {
    var name: String { get }
    func receipt(amount: Int) -> String
}

struct CashPayment: PaymentMethod {
    let name = "Cash"
    func receipt(amount: Int) -> String {
        "Cash received: \(amount)"
    }
}

struct CardPayment: PaymentMethod {
    let name = "Card"
    func receipt(amount: Int) -> String {
        "Card charged: \(amount)"
    }
}

let methods: [any PaymentMethod] = [CashPayment(), CardPayment()]
for method in methods {
    print(method.name, method.receipt(amount: 500))
}
