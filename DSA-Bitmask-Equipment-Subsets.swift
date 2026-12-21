func subsets<T>(_ items: [T]) -> [[T]] {
    precondition(items.count <= 16)
    return (0..<(1 << items.count)).map { mask in
        items.enumerated().compactMap { index, item in
            mask & (1 << index) != 0 ? item : nil
        }
    }
}

let kits = subsets(["Camera", "Lens", "Tripod"])
precondition(kits.count == 8)
precondition(kits.first == [])
precondition(kits.last == ["Camera", "Lens", "Tripod"])
for kit in kits { print(kit) }
