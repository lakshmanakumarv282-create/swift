import CoreLocation
import Foundation

final class LocationAuthorizationMonitor: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    var onStatusChange: ((CLAuthorizationStatus) -> Void)?

    override init() {
        super.init()
        manager.delegate = self
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        onStatusChange?(manager.authorizationStatus)
    }
}

let locationMonitor = LocationAuthorizationMonitor()
locationMonitor.onStatusChange = { status in
    switch status {
    case .notDetermined:
        print("Location permission not determined")
    case .restricted:
        print("Location access restricted")
    case .denied:
        print("Location access denied")
    case .authorizedAlways:
        print("Location always authorized")
    case .authorizedWhenInUse:
        print("Location authorized while in use")
    @unknown default:
        print("Unknown location authorization")
    }
}
locationMonitor.requestPermission()
