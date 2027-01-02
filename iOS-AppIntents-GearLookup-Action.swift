import AppIntents

struct GearLookupIntent: AppIntent {
    static var title: LocalizedStringResource = "Find Gear"
    static var description = IntentDescription("Find an item in the photography gear inventory.")

    @Parameter(title: "Gear Name")
    var gearName: String

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let normalizedName = gearName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !normalizedName.isEmpty else {
            return .result(dialog: "Enter a gear name to search.")
        }
        return .result(dialog: "Searching your inventory for \(normalizedName).")
    }
}

struct GearShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: GearLookupIntent(),
            phrases: ["Find gear in \(.applicationName)", "Search my gear with \(.applicationName)"],
            shortTitle: "Find Gear",
            systemImageName: "camera"
        )
    }
}
