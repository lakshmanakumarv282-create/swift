import SwiftUI
import Foundation

struct RemoteUser: Decodable, Identifiable {
    let id: Int
    let name: String
    let email: String
}

@MainActor
final class UserListModel: ObservableObject {
    @Published private(set) var users: [RemoteUser] = []
    @Published private(set) var loading = false
    @Published private(set) var message = ""

    func load() async {
        guard !loading else { return }
        loading = true
        message = ""
        defer { loading = false }
        do {
            var components = URLComponents()
            components.scheme = "https"
            components.host = "jsonplaceholder.typicode.com"
            components.path = "/users"
            guard let url = components.url else { throw URLError(.badURL) }
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                throw URLError(.badServerResponse)
            }
            users = try JSONDecoder().decode([RemoteUser].self, from: data)
        } catch {
            if !Task.isCancelled { message = error.localizedDescription }
        }
    }
}

struct RemoteUserScreen: View {
    @StateObject private var model = UserListModel()

    var body: some View {
        NavigationStack {
            List {
                if model.loading { ProgressView() }
                if !model.message.isEmpty { Text(model.message) }
                ForEach(model.users) { user in
                    VStack(alignment: .leading) {
                        Text(user.name)
                        Text(user.email).font(.caption)
                    }
                }
            }
            .navigationTitle("Remote Users")
            .task { await model.load() }
            .refreshable { await model.load() }
        }
    }
}

@main
struct RemoteUserListApp: App {
    var body: some Scene {
        WindowGroup { RemoteUserScreen() }
    }
}
