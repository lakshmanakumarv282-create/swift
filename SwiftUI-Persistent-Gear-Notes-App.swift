import SwiftUI
import Foundation

struct PersistentGearNotesScreen: View {
    @State private var notes = UserDefaults.standard.stringArray(forKey: "practiceGearNotes") ?? []
    @State private var draft = ""

    var body: some View {
        NavigationStack {
            List {
                Section("New note") {
                    TextField("Maintenance note", text: $draft)
                    Button("Save") {
                        notes.append(draft.trimmingCharacters(in: .whitespacesAndNewlines))
                        draft = ""
                        persist()
                    }
                    .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                Section("Saved notes") {
                    ForEach(notes.indices, id: \.self) { index in
                        Text(notes[index])
                    }
                    .onDelete { offsets in
                        notes.remove(atOffsets: offsets)
                        persist()
                    }
                }
            }
            .navigationTitle("Gear notes")
        }
    }

    private func persist() {
        UserDefaults.standard.set(notes, forKey: "practiceGearNotes")
    }
}

@main
struct PersistentGearNotesApp: App {
    var body: some Scene {
        WindowGroup {
            PersistentGearNotesScreen()
        }
    }
}
