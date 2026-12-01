struct Equipment {
    let name: String
    let category: String
}

func search(_ items: [Equipment], query: String, category: String?) -> [Equipment] {
    items.filter { item in
        let matchesName = query.isEmpty || item.name.lowercased().contains(query.lowercased())
        let matchesCategory = category == nil || item.category == category
        return matchesName && matchesCategory
    }
}

let items = [Equipment(name: "Wide Lens", category: "Lens"), Equipment(name: "Camera Body", category: "Camera"), Equipment(name: "Prime Lens", category: "Lens")]
print(search(items, query: "prime", category: "Lens").map { $0.name })
