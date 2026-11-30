struct Camera: Identifiable, Equatable {
    let id: Int
    let model: String
}

func findItem<T: Identifiable>(in items: [T], id: T.ID) -> T? {
    items.first { $0.id == id }
}

let cameras = [Camera(id: 1, model: "Camera A"), Camera(id: 2, model: "Camera B")]
print(findItem(in: cameras, id: 2)?.model ?? "Not found")
print(findItem(in: cameras, id: 3)?.model ?? "Not found")
print(cameras[0] == cameras[1])
