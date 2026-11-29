class Owner {
    let name: String
    var device: Device?

    init(name: String) {
        self.name = name
    }

    deinit {
        print("Owner released")
    }
}

class Device {
    weak var owner: Owner?

    deinit {
        print("Device released")
    }
}

var owner: Owner? = Owner(name: "Priya")
var device: Device? = Device()
owner?.device = device
device?.owner = owner
print(device?.owner?.name ?? "No owner")
owner = nil
print(device?.owner?.name ?? "No owner")
device = nil
