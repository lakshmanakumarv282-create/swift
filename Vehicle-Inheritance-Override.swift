class Vehicle {
    func travel() -> String {
        "Travelling"
    }
}

class Bicycle: Vehicle {
    override func travel() -> String {
        "Pedalling"
    }
}

class Bus: Vehicle {
    override func travel() -> String {
        "Carrying passengers"
    }
}

let vehicles: [Vehicle] = [Vehicle(), Bicycle(), Bus()]
for vehicle in vehicles {
    print(vehicle.travel())
}
