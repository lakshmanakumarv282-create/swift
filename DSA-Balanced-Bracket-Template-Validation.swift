func isBalanced(_ text: String) -> Bool {
    let pairs: [Character: Character] = [")": "(", "]": "[", "}": "{"]
    let openings = Set(pairs.values)
    var stack: [Character] = []
    for character in text {
        if openings.contains(character) {
            stack.append(character)
        } else if let expected = pairs[character] {
            guard stack.popLast() == expected else { return false }
        }
    }
    return stack.isEmpty
}
precondition(isBalanced("{camera:[lens]}"))
precondition(!isBalanced("([)]"))
print(isBalanced("(photo)"))
