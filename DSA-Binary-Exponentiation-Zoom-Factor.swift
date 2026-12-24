func power(_ base: Double, exponent: Int) -> Double {
    var remaining = exponent.magnitude
    var factor = exponent < 0 ? 1 / base : base
    var result = 1.0
    while remaining > 0 {
        if remaining % 2 == 1 { result *= factor }
        remaining /= 2
        if remaining > 0 { factor *= factor }
    }
    return result
}
precondition(power(2, exponent: 10) == 1024)
precondition(power(2, exponent: -3) == 0.125)
precondition(power(5, exponent: 0) == 1)
print(power(1.5, exponent: 4))
