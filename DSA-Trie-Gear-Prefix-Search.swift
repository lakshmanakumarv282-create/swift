final class TrieNode {
    var children: [Character: TrieNode] = [:]
    var isWord = false
}

final class GearTrie {
    private let root = TrieNode()

    func insert(_ word: String) {
        var node = root
        for character in word.lowercased() {
            if node.children[character] == nil {
                node.children[character] = TrieNode()
            }
            if let next = node.children[character] {
                node = next
            }
        }
        node.isWord = true
    }

    func suggestions(for prefix: String) -> [String] {
        let normalized = prefix.lowercased()
        var node = root
        for character in normalized {
            guard let next = node.children[character] else { return [] }
            node = next
        }
        var results: [String] = []
        func collect(_ current: TrieNode, _ text: String) {
            if current.isWord {
                results.append(text)
            }
            for character in current.children.keys.sorted() {
                if let child = current.children[character] {
                    collect(child, text + String(character))
                }
            }
        }
        collect(node, normalized)
        return results
    }
}

let gear = GearTrie()
for item in ["Camera", "Camera Bag", "Card Reader", "Lens"] {
    gear.insert(item)
}
let matches = gear.suggestions(for: "CAM")
precondition(matches == ["camera", "camera bag"])
precondition(gear.suggestions(for: "Tripod").isEmpty)
print(matches)
