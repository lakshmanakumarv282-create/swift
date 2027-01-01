import Foundation
import StoreKit

@MainActor
final class EntitlementMonitor: ObservableObject {
    @Published private(set) var activeProductIDs: Set<String> = []

    func refresh(productIDs: Set<String>) async {
        var active = Set<String>()
        for await result in Transaction.currentEntitlements {
            guard case .verified(let transaction) = result,
                  productIDs.contains(transaction.productID),
                  transaction.revocationDate == nil,
                  transaction.expirationDate.map({ $0 > Date() }) ?? true else {
                continue
            }
            active.insert(transaction.productID)
        }
        activeProductIDs = active
    }

    func observeUpdates(productIDs: Set<String>) async {
        for await result in Transaction.updates {
            guard case .verified(let transaction) = result else {
                continue
            }
            if productIDs.contains(transaction.productID) {
                await transaction.finish()
                await refresh(productIDs: productIDs)
            }
        }
    }

    func hasAccess(to productID: String) -> Bool {
        activeProductIDs.contains(productID)
    }
}

@MainActor
func createEntitlementMonitor() -> EntitlementMonitor {
    EntitlementMonitor()
}
