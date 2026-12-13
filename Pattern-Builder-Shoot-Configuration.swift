struct ShootConfiguration {
    let location: String
    let lens: String
    let tripod: Bool
}
struct ShootBuilder {
    private var location = ""
    private var lens = "35mm"
    private var tripod = false
    func at(_ value: String) -> Self {
        var copy = self
        copy.location = value
        return copy
    }
    func using(_ value: String) -> Self {
        var copy = self
        copy.lens = value
        return copy
    }
    func withTripod() -> Self {
        var copy = self
        copy.tripod = true
        return copy
    }
    func build() -> ShootConfiguration? {
        guard !location.isEmpty, !lens.isEmpty else { return nil }
        return ShootConfiguration(location: location, lens: lens, tripod: tripod)
    }
}
if let plan = ShootBuilder().at("Studio").using("50mm").withTripod().build() {
    print(plan.location, plan.lens, plan.tripod)
}
