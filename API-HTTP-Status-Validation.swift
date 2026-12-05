import Foundation

enum ResponseError: Error {
    case unauthorized
    case notFound
    case serverFailure(Int)
    case unexpectedStatus(Int)
}

func validate(_ status: Int) throws {
    switch status {
    case 200...299: return
    case 401: throw ResponseError.unauthorized
    case 404: throw ResponseError.notFound
    case 500...599: throw ResponseError.serverFailure(status)
    default: throw ResponseError.unexpectedStatus(status)
    }
}

for status in [200, 401, 404, 503] {
    do {
        try validate(status)
        print(status, "Success")
    } catch {
        print(status, error)
    }
}
