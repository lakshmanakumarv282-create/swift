import SwiftUI

struct EditableGear: Identifiable {
    let id: UUID
    var name: String
}

struct GearEditorView: View {
    @State private var gear = EditableGear(id: UUID(), name: "Mirrorless Camera")
    @Environment(\.undoManager) private var undoManager

    var body: some View {
        VStack(spacing: 20) {
            Text(gear.name)

            HStack {
                Button("Rename") {
                    updateName("Professional Camera")
                }

                Button("Undo") {
                    undoManager?.undo()
                }
                .disabled(undoManager?.canUndo == false)

                Button("Redo") {
                    undoManager?.redo()
                }
                .disabled(undoManager?.canRedo == false)
            }
        }
        .padding()
    }

    private func updateName(_ newName: String) {
        let previousName = gear.name
        undoManager?.registerUndo(withTarget: self) { target in
            target.gear.name = previousName
        }
        undoManager?.setActionName("Rename Gear")
        gear.name = newName
    }
}

@main
struct UndoableGearEditorApp: App {
    var body: some Scene {
        WindowGroup {
            GearEditorView()
        }
    }
}
