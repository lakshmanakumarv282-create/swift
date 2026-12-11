func clamped<T: Comparable>(_ value: T, to range: ClosedRange<T>) -> T {
    min(max(value, range.lowerBound), range.upperBound)
}

print(clamped(3200, to: 100...1600))
print(clamped(1.2, to: 1.8...16.0))
print(clamped(400, to: 100...1600))
