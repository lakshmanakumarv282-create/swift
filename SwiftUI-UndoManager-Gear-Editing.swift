import SwiftUI

@MainActor
final class GearEditorModel: ObservableObject {
    @Published var name = "Mirrorless Camera"
}

struct GearEditorView: View {
    @StateObject private var model = GearEditorModel()
    @Environment(\.undoManager) private var undoManager

    var body: some View {
        VStack(spacing: 20) {
            Text(model.name)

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
        let previousName = model.name
        undoManager?.registerUndo(withTarget: model) { target in
            target.name = previousName
        }
        undoManager?.setActionName("Rename Gear")
        model.name = newName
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
