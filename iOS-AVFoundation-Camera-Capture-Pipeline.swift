import AVFoundation
import Foundation

final class GearPhotoCapturePipeline: NSObject, AVCapturePhotoCaptureDelegate {
    let session = AVCaptureSession()

    private let photoOutput = AVCapturePhotoOutput()
    private let sessionQueue = DispatchQueue(label: "gear.camera.session")
    private var captureCompletion: ((Result<Data, Error>) -> Void)?

    enum CaptureError: Error {
        case cameraUnavailable
        case outputUnavailable
        case captureAlreadyRunning
        case missingPhotoData
    }

    func configure() async throws {
        try await withCheckedThrowingContinuation { continuation in
            sessionQueue.async {
                self.session.beginConfiguration()
                self.session.sessionPreset = .photo

                guard
                    let camera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
                    let input = try? AVCaptureDeviceInput(device: camera),
                    self.session.canAddInput(input),
                    self.session.canAddOutput(self.photoOutput)
                else {
                    self.session.commitConfiguration()
                    continuation.resume(throwing: CaptureError.cameraUnavailable)
                    return
                }

                self.session.addInput(input)
                self.session.addOutput(self.photoOutput)
                self.session.commitConfiguration()
                continuation.resume()
            }
        }
    }

    func start() {
        sessionQueue.async {
            guard !self.session.isRunning else { return }
            self.session.startRunning()
        }
    }

    func stop() {
        sessionQueue.async {
            guard self.session.isRunning else { return }
            self.session.stopRunning()
        }
    }

    func capturePhoto() async throws -> Data {
        try await withCheckedThrowingContinuation { continuation in
            sessionQueue.async {
                guard self.captureCompletion == nil else {
                    continuation.resume(throwing: CaptureError.captureAlreadyRunning)
                    return
                }

                self.captureCompletion = { result in
                    continuation.resume(with: result)
                }

                self.photoOutput.capturePhoto(
                    with: AVCapturePhotoSettings(),
                    delegate: self
                )
            }
        }
    }

    func photoOutput(
        _ output: AVCapturePhotoOutput,
        didFinishProcessingPhoto photo: AVCapturePhoto,
        error: Error?
    ) {
        sessionQueue.async {
            guard let completion = self.captureCompletion else { return }
            self.captureCompletion = nil

            if let error {
                completion(.failure(error))
            } else if let data = photo.fileDataRepresentation() {
                completion(.success(data))
            } else {
                completion(.failure(CaptureError.missingPhotoData))
            }
        }
    }
}
