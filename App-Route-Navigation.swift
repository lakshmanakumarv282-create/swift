enum Route: Equatable {
    case dashboard
    case inventory
    case details(Int)
}

struct Router {
    private(set) var path: [Route] = []

    var current: Route {
        path.last ?? .dashboard
    }

    mutating func push(_ route: Route) {
        path.append(route)
    }

    mutating func back() {
        _ = path.popLast()
    }
}

var router = Router()
router.push(.inventory)
router.push(.details(42))
print(router.current)
router.back()
print(router.current)
