import SwiftUI
import SwiftData

@Model
final class FavoriteLens {
    var name: String
    var favorite: Bool
    init(name: String, favorite: Bool) {
        self.name = name
        self.favorite = favorite
    }
}

struct FavoriteLensList: View {
    @Query(filter: #Predicate<FavoriteLens> { $0.favorite == true }, sort: \FavoriteLens.name)
    private var favorites: [FavoriteLens]

    var body: some View {
        ForEach(favorites) { Text($0.name) }
    }
}

struct FavoriteLensScreen: View {
    @Environment(\.modelContext) private var context
    @Query private var lenses: [FavoriteLens]

    var body: some View {
        List {
            Button("Add sample lenses") {
                context.insert(FavoriteLens(name: "35mm", favorite: true))
                context.insert(FavoriteLens(name: "85mm", favorite: false))
            }
            Section("All lenses") {
                ForEach(lenses) { lens in
                    Button {
                        lens.favorite.toggle()
                    } label: {
                        Label(lens.name, systemImage: lens.favorite ? "star.fill" : "star")
                    }
                }
            }
            Section("Favorites") { FavoriteLensList() }
        }
    }
}

@main
struct FavoritePredicateApp: App {
    var body: some Scene {
        WindowGroup { FavoriteLensScreen() }
            .modelContainer(for: FavoriteLens.self)
    }
}
