func lightingCombinations(_ lights: [String], count: Int) -> [[String]] {
    guard count >= 0, count <= lights.count else { return [] }
    var result: [[String]] = []
    var selected: [String] = []
    func search(_ start: Int) {
        if selected.count == count {
            result.append(selected)
            return
        }
        for index in start..<lights.count {
            selected.append(lights[index])
            search(index + 1)
            selected.removeLast()
        }
    }
    search(0)
    return result
}

let lights = ["Key", "Fill", "Rim", "Softbox"]
precondition(lightingCombinations(lights, count: 2).count == 6)
precondition(lightingCombinations(lights, count: 0) == [[]])
print(lightingCombinations(lights, count: 2))
