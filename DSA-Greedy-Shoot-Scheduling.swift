struct Shoot {
    let name: String
    let start: Int
    let end: Int
}

func schedule(_ shoots: [Shoot]) -> [Shoot] {
    var selected: [Shoot] = []
    for shoot in shoots.filter({ $0.start < $0.end }).sorted(by: { $0.end < $1.end }) {
        if selected.last.map({ shoot.start >= $0.end }) ?? true {
            selected.append(shoot)
        }
    }
    return selected
}

let shoots = [
    Shoot(name: "Portrait", start: 9, end: 11),
    Shoot(name: "Product", start: 10, end: 12),
    Shoot(name: "Wedding", start: 11, end: 14),
    Shoot(name: "Nature", start: 14, end: 16)
]

let result = schedule(shoots)
precondition(result.map { $0.name } == ["Portrait", "Wedding", "Nature"])
precondition(schedule([]).isEmpty)
print(result.map { $0.name })
