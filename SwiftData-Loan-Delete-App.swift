import SwiftUI
import SwiftData

@Model
final class LoanRecord {
    var borrower: String
    init(borrower: String) { self.borrower = borrower }
}

struct LoanScreen: View {
    @Environment(\.modelContext) private var context
    @Query private var loans: [LoanRecord]
    @State private var message = ""

    var body: some View {
        NavigationStack {
            List {
                Button("Add sample loan") {
                    context.insert(LoanRecord(borrower: "Alex"))
                    save()
                }
                ForEach(loans) { loan in
                    Text(loan.borrower)
                }
                .onDelete { offsets in
                    for index in offsets { context.delete(loans[index]) }
                    save()
                }
                if !message.isEmpty { Text(message) }
            }
            .navigationTitle("Equipment Loans")
            .toolbar { EditButton() }
        }
    }

    private func save() {
        do {
            try context.save()
            message = ""
        } catch {
            context.rollback()
            message = error.localizedDescription
        }
    }
}

@main
struct LoanDeleteApp: App {
    var body: some Scene {
        WindowGroup { LoanScreen() }
            .modelContainer(for: LoanRecord.self)
    }
}
