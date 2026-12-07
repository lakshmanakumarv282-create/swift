import SwiftUI
import SwiftData

@Model
final class MaintenanceRecord {
    var title: String
    var completed: Bool
    init(title: String, completed: Bool = false) {
        self.title = title
        self.completed = completed
    }
}

struct MaintenanceScreen: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \MaintenanceRecord.title) private var records: [MaintenanceRecord]
    @State private var message = ""

    var body: some View {
        List {
            Button("Add cleaning task") {
                context.insert(MaintenanceRecord(title: "Clean lens"))
                save()
            }
            ForEach(records) { record in
                Button {
                    record.completed.toggle()
                    save()
                } label: {
                    Label(record.title, systemImage: record.completed ? "checkmark.circle.fill" : "circle")
                }
            }
            if !message.isEmpty { Text(message) }
        }
    }

    private func save() {
        do {
            try context.save()
            message = ""
        } catch {
            context.rollback()
            message = error.localizedDescription
        }
    }
}

@main
struct MaintenanceUpdateApp: App {
    var body: some Scene {
        WindowGroup { MaintenanceScreen() }
            .modelContainer(for: MaintenanceRecord.self)
    }
}
