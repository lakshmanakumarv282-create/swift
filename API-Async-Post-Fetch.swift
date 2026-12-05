import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

struct Post: Decodable {
    let id: Int
    let title: String
}

func fetchPost() async throws -> Post {
    var components = URLComponents()
    components.scheme = "https"
    components.host = "jsonplaceholder.typicode.com"
    components.path = "/posts/1"
    guard let url = components.url else { throw URLError(.badURL) }
    let (data, response) = try await URLSession.shared.data(from: url)
    guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
        throw URLError(.badServerResponse)
    }
    return try JSONDecoder().decode(Post.self, from: data)
}

do {
    let post = try await fetchPost()
    print(post.id, post.title)
} catch {
    print(error.localizedDescription)
}
