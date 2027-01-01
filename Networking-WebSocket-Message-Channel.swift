import Foundation

actor WebSocketMessageChannel {
    private var task: URLSessionWebSocketTask?

    func connect(to url: URL) {
        let connection = URLSession.shared.webSocketTask(with: url)
        task = connection
        connection.resume()
    }

    func send(_ message: String) async throws {
        guard let task else {
            throw URLError(.notConnectedToInternet)
        }
        try await task.send(.string(message))
    }

    func receive() async throws -> String {
        guard let task else {
            throw URLError(.notConnectedToInternet)
        }
        let message = try await task.receive()
        switch message {
        case .string(let value):
            return value
        case .data(let data):
            return String(decoding: data, as: UTF8.self)
        @unknown default:
            throw URLError(.cannotDecodeContentData)
        }
    }

    func disconnect() {
        task?.cancel(with: .normalClosure, reason: nil)
        task = nil
    }
}

func demonstrateMessageChannel() async throws {
    let channel = WebSocketMessageChannel()
    await channel.connect(to: URL(string: "wss://echo.websocket.events")!)
    try await channel.send("Swift practice message")
    let response = try await channel.receive()
    print(response)
    await channel.disconnect()
}
