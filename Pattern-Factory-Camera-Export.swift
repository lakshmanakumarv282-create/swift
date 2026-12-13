protocol ExportFormat {
    func render(_ title: String) -> String
}
struct PlainExport: ExportFormat {
    func render(_ title: String) -> String { title }
}
struct BracketExport: ExportFormat {
    func render(_ title: String) -> String { "[" + title + "]" }
}
enum ExportKind {
    case plain, bracketed
    func make() -> any ExportFormat {
        switch self {
        case .plain: return PlainExport()
        case .bracketed: return BracketExport()
        }
    }
}
for kind in [ExportKind.plain, .bracketed] {
    print(kind.make().render("Camera inventory"))
}
