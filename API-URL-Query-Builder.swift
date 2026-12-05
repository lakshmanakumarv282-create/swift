import Foundation

var components = URLComponents()
components.scheme = "https"
components.host = "example.com"
components.path = "/products"
components.queryItems = [
    URLQueryItem(name: "search", value: "camera lens"),
    URLQueryItem(name: "limit", value: "10")
]
if let url = components.url {
    print(url.absoluteString)
}
