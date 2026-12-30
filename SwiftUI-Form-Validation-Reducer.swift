import SwiftUI

struct GearFormState {
    var name = ""
    var serialNumber = ""
    var submitted = false

    var nameError: String? {
        name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Enter a gear name" : nil
    }

    var serialError: String? {
        serialNumber.trimmingCharacters(in: .whitespacesAndNewlines).count < 4 ? "Enter at least four characters" : nil
    }

    var isValid: Bool {
        nameError == nil && serialError == nil
    }
}

enum GearFormAction {
    case nameChanged(String)
    case serialChanged(String)
    case submit
}

struct GearFormReducer {
    static func reduce(_ state: inout GearFormState, action: GearFormAction) {
        switch action {
        case .nameChanged(let value):
            state.name = value
        case .serialChanged(let value):
            state.serialNumber = value
        case .submit:
            state.submitted = true
        }
    }
}

struct GearRegistrationForm: View {
    @State private var state = GearFormState()

    var body: some View {
        Form {
            Section("Equipment details") {
                TextField("Gear name", text: binding(for: .nameChanged))
                if state.submitted, let error = state.nameError {
                    Text(error).foregroundStyle(.red)
                }
                TextField("Serial number", text: binding(for: .serialChanged))
                if state.submitted, let error = state.serialError {
                    Text(error).foregroundStyle(.red)
                }
            }
            Button("Save gear") {
                GearFormReducer.reduce(&state, action: .submit)
            }
            if state.submitted && state.isValid {
                Text("Gear details are valid").foregroundStyle(.green)
            }
        }
    }

    private func binding(for action: @escaping (String) -> GearFormAction) -> Binding<String> {
        Binding(
            get: {
                switch action("") {
                case .nameChanged:
                    return state.name
                case .serialChanged:
                    return state.serialNumber
                default:
                    return ""
                }
            },
            set: { value in
                GearFormReducer.reduce(&state, action: action(value))
            }
        )
    }
}
