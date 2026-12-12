func batteryStatus(_ level: Int) -> String {
    switch level {
    case 0...20: return "Low"
    case 21...100: return "Ready"
    default: return "Invalid"
    }
}

let cases = [(-1, "Invalid"), (0, "Low"), (20, "Low"), (21, "Ready"), (100, "Ready"), (101, "Invalid")]
for (input, expected) in cases {
    precondition(batteryStatus(input) == expected)
}
print("All boundary tests passed")
