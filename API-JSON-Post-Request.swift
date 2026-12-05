import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

struct Draft: Encodable {
    let title: String
    let body: String
    let userId: Int
}

func makeRequest(_ draft: Draft) throws -> URLRequest {
    var components = URLComponents()
    components.scheme = "https"
    components.host = "jsonplaceholder.typicode.com"
    components.path = "/posts"
    guard let url = components.url else { throw URLError(.badURL) }
    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    request.httpBody = try JSONEncoder().encode(draft)
    return request
}

do {
    let request = try makeRequest(Draft(title: "Camera", body: "Inventory note", userId: 1))
    print(request.httpMethod ?? "")
    if let data = request.httpBody {
        print(String(decoding: data, as: UTF8.self))
    }
} catch {
    print(error.localizedDescription)
}
