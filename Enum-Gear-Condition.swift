enum GearCondition: String, CaseIterable {
    case excellent = "Excellent"
    case good = "Good"
    case needsRepair = "Needs repair"
}

for condition in GearCondition.allCases {
    print(condition.rawValue)
}
let savedCondition = GearCondition(rawValue: "Good")
print(savedCondition?.rawValue ?? "Unknown")
