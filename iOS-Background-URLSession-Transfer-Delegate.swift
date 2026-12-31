import Foundation

final class TransferDelegate: NSObject, URLSessionDownloadDelegate {
    private let completion: (URL?) -> Void

    init(completion: @escaping (URL?) -> Void) {
        self.completion = completion
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo location: URL) {
        let destination = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
            .appendingPathExtension("download")

        do {
            try FileManager.default.moveItem(at: location, to: destination)
            completion(destination)
        } catch {
            completion(nil)
        }
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        if error != nil {
            completion(nil)
        }
    }
}

final class BackgroundTransferService {
    private let delegate: TransferDelegate
    private lazy var session: URLSession = {
        let configuration = URLSessionConfiguration.background(withIdentifier: "com.practice.swift.background-transfer")
        configuration.sessionSendsLaunchEvents = true
        configuration.isDiscretionary = false
        return URLSession(configuration: configuration, delegate: delegate, delegateQueue: nil)
    }()

    init(completion: @escaping (URL?) -> Void) {
        delegate = TransferDelegate(completion: completion)
    }

    func download(from url: URL) {
        session.downloadTask(with: url).resume()
    }
}

@main
struct BackgroundTransferExample {
    static func main() {
        let service = BackgroundTransferService { location in
            print(location?.lastPathComponent ?? "Transfer failed")
        }
        service.download(from: URL(string: "https://example.com")!)
        withExtendedLifetime(service) {}
    }
}
