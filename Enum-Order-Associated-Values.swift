enum OrderStatus {
    case pending
    case shipped(trackingID: String)
    case delivered(days: Int)
    case cancelled(reason: String)

    var message: String {
        switch self {
        case .pending: return "Pending"
        case .shipped(let id): return "Tracking: \(id)"
        case .delivered(let days): return "Delivered in \(days) days"
        case .cancelled(let reason): return "Cancelled: \(reason)"
        }
    }
}

let orders: [OrderStatus] = [.pending, .shipped(trackingID: "A102"), .delivered(days: 3), .cancelled(reason: "Out of stock")]
for order in orders {
    print(order.message)
}
