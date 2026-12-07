import SwiftUI
import SwiftData

@Model
final class GearRecord {
    var name: String
    init(name: String) { self.name = name }
}

struct GearRecordScreen: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \GearRecord.name) private var records: [GearRecord]
    @State private var name = ""
    @State private var message = ""

    var body: some View {
        NavigationStack {
            List {
                TextField("Gear name", text: $name)
                Button("Save") {
                    context.insert(GearRecord(name: name.trimmingCharacters(in: .whitespacesAndNewlines)))
                    do {
                        try context.save()
                        name = ""
                        message = ""
                    } catch {
                        context.rollback()
                        message = error.localizedDescription
                    }
                }
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                ForEach(records) { Text($0.name) }
                if !message.isEmpty { Text(message) }
            }
            .navigationTitle("Saved Gear")
        }
    }
}

@main
struct GearRecordApp: App {
    var body: some Scene {
        WindowGroup { GearRecordScreen() }
            .modelContainer(for: GearRecord.self)
    }
}
