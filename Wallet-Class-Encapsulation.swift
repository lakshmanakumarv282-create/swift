final class Wallet {
    private(set) var balance = 0

    func deposit(_ amount: Int) -> Bool {
        guard amount > 0, amount <= Int.max - balance else { return false }
        balance += amount
        return true
    }

    func spend(_ amount: Int) -> Bool {
        guard amount > 0, amount <= balance else { return false }
        balance -= amount
        return true
    }
}

let wallet = Wallet()
print(wallet.deposit(500))
print(wallet.spend(120))
print(wallet.spend(900))
print(wallet.balance)
