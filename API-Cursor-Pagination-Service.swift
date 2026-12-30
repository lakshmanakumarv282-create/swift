import Foundation

struct CursorPage<Item: Decodable>: Decodable {
    let items: [Item]
    let nextCursor: String?
}

enum PaginationError: Error {
    case invalidResponse
}

struct CursorPaginationService<Item: Decodable> {
    let endpoint: URL
    let session: URLSession

    init(endpoint: URL, session: URLSession = .shared) {
        self.endpoint = endpoint
        self.session = session
    }

    func page(after cursor: String? = nil) async throws -> CursorPage<Item> {
        var components = URLComponents(url: endpoint, resolvingAgainstBaseURL: false)
        if let cursor {
            components?.queryItems = (components?.queryItems ?? []) + [URLQueryItem(name: "cursor", value: cursor)]
        }
        guard let url = components?.url else {
            throw PaginationError.invalidResponse
        }
        let (data, response) = try await session.data(from: url)
        guard let response = response as? HTTPURLResponse, (200..<300).contains(response.statusCode) else {
            throw PaginationError.invalidResponse
        }
        return try JSONDecoder().decode(CursorPage<Item>.self, from: data)
    }
}

struct GearSummary: Decodable, Identifiable {
    let id: Int
    let name: String
}

func loadAllGearPages(using service: CursorPaginationService<GearSummary>) async throws -> [GearSummary] {
    var results: [GearSummary] = []
    var cursor: String?
    repeat {
        let page = try await service.page(after: cursor)
        results.append(contentsOf: page.items)
        cursor = page.nextCursor
    } while cursor != nil
    return results
}
