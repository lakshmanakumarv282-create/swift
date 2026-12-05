import Foundation

let json = """
{"items":[{"product_id":1,"display_name":"Tripod"}],"total_count":1}
"""
let decoder = JSONDecoder()
decoder.keyDecodingStrategy = .convertFromSnakeCase

struct Response: Decodable {
    struct Item: Decodable {
        let productId: Int
        let displayName: String
    }
    let items: [Item]
    let totalCount: Int
}

do {
    let response = try decoder.decode(Response.self, from: Data(json.utf8))
    print(response.totalCount)
    for item in response.items {
        print(item.productId, item.displayName)
    }
} catch {
    print(error.localizedDescription)
}
