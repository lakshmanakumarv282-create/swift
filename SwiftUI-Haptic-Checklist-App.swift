import SwiftUI
import UIKit

struct HapticChecklistScreen: View {
    @State private var checked: Set<String> = []
    let items = ["Camera", "Battery", "Memory card", "Lens"]

    var body: some View {
        List {
            ForEach(items, id: \.self) { item in
                Button {
                    if checked.contains(item) {
                        checked.remove(item)
                    } else {
                        checked.insert(item)
                    }
                    if checked.count == items.count {
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                    } else {
                        UISelectionFeedbackGenerator().selectionChanged()
                    }
                } label: {
                    Label(item, systemImage: checked.contains(item) ? "checkmark.circle.fill" : "circle")
                }
            }
            Text("\(checked.count) of \(items.count) packed")
        }
    }
}

@main
struct HapticChecklistApp: App {
    var body: some Scene {
        WindowGroup { HapticChecklistScreen() }
    }
}
