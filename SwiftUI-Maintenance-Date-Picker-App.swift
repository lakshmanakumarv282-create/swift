import SwiftUI

struct MaintenanceDateScreen: View {
    @State private var dueDate = Date()
    @State private var savedDate: Date?

    var body: some View {
        Form {
            DatePicker("Service date", selection: $dueDate,
                       in: Calendar.current.startOfDay(for: Date())...,
                       displayedComponents: .date)
            Button("Save date") { savedDate = dueDate }
            if let savedDate {
                Text(savedDate, format: .dateTime.day().month().year())
            }
        }
    }
}

@main
struct MaintenanceDatePickerApp: App {
    var body: some Scene {
        WindowGroup { MaintenanceDateScreen() }
    }
}
