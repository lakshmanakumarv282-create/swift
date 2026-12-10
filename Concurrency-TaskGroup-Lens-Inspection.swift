import Foundation

func inspect(_ lens: String) async -> String {
    await Task.yield()
    return lens + ": inspected"
}

let lenses = ["35mm", "50mm", "85mm"]
let results = await withTaskGroup(of: String.self) { group in
    for lens in lenses {
        group.addTask { await inspect(lens) }
    }
    var reports: [String] = []
    for await report in group {
        reports.append(report)
    }
    return reports.sorted()
}
for report in results {
    print(report)
}
