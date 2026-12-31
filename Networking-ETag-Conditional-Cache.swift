import Foundation

struct CachedResponse: Sendable {
    let data: Data
    let entityTag: String?
}

actor ResponseCache {
    private var storage: [URL: CachedResponse] = [:]

    func response(for url: URL) -> CachedResponse? {
        storage[url]
    }

    func store(_ response: CachedResponse, for url: URL) {
        storage[url] = response
    }
}

enum ConditionalRequestError: Error {
    case invalidResponse
    case unexpectedStatus(Int)
}

struct ConditionalHTTPClient {
    let session: URLSession
    let cache: ResponseCache

    func data(from url: URL) async throws -> Data {
        var request = URLRequest(url: url)

        if let cached = await cache.response(for: url), let entityTag = cached.entityTag {
            request.setValue(entityTag, forHTTPHeaderField: "If-None-Match")
        }

        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw ConditionalRequestError.invalidResponse
        }

        if httpResponse.statusCode == 304, let cached = await cache.response(for: url) {
            return cached.data
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw ConditionalRequestError.unexpectedStatus(httpResponse.statusCode)
        }

        let entityTag = httpResponse.value(forHTTPHeaderField: "ETag")
        await cache.store(CachedResponse(data: data, entityTag: entityTag), for: url)
        return data
    }
}

@main
struct ConditionalCacheExample {
    static func main() async throws {
        let cache = ResponseCache()
        let client = ConditionalHTTPClient(session: .shared, cache: cache)
        let url = URL(string: "https://example.com")!
        let data = try await client.data(from: url)
        print(data.count)
    }
}
