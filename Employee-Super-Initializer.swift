class Employee {
    let name: String

    init(name: String) {
        self.name = name
    }

    func details() -> String {
        name
    }
}

class Developer: Employee {
    let language: String

    init(name: String, language: String) {
        self.language = language
        super.init(name: name)
    }

    override func details() -> String {
        "\(super.details()) develops in \(language)"
    }
}

let developer = Developer(name: "Meena", language: "Swift")
print(developer.details())
