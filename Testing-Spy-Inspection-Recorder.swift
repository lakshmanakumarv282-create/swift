protocol InspectionRecorder {
    func record(_ name: String)
}

final class RecorderSpy: InspectionRecorder {
    private(set) var calls: [String] = []

    func record(_ name: String) {
        calls.append(name)
    }
}

struct Inspection {
    let recorder: any InspectionRecorder

    func complete(name: String) {
        guard !name.isEmpty else { return }
        recorder.record(name)
    }
}

let spy = RecorderSpy()
let inspection = Inspection(recorder: spy)
inspection.complete(name: "")
precondition(spy.calls.isEmpty)
inspection.complete(name: "Tripod")
inspection.complete(name: "Lens")
precondition(spy.calls == ["Tripod", "Lens"])
print("Interaction tests passed")
