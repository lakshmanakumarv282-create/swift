import Foundation

struct GearSnapshot: Equatable, Sendable {
    let id: UUID
    var name: String
    var location: String
    var revision: Int
    var modifiedAt: Date
}

enum MergeDecision: Equatable {
    case local
    case remote
    case merged
}

struct MergeResult {
    let snapshot: GearSnapshot
    let decision: MergeDecision
}

struct GearConflictResolver {
    func resolve(local: GearSnapshot, remote: GearSnapshot) -> MergeResult {
        precondition(local.id == remote.id)

        if local.revision > remote.revision {
            return MergeResult(snapshot: local, decision: .local)
        }

        if remote.revision > local.revision {
            return MergeResult(snapshot: remote, decision: .remote)
        }

        if local == remote {
            return MergeResult(snapshot: local, decision: .local)
        }

        var merged = local.modifiedAt >= remote.modifiedAt ? local : remote
        merged.name = local.name.isEmpty ? remote.name : local.name
        merged.location = remote.location.isEmpty ? local.location : remote.location
        merged.revision = max(local.revision, remote.revision) + 1
        merged.modifiedAt = max(local.modifiedAt, remote.modifiedAt)

        return MergeResult(snapshot: merged, decision: .merged)
    }
}

@main
struct OfflineMergeExample {
    static func main() {
        let identifier = UUID()
        let now = Date()
        let local = GearSnapshot(id: identifier, name: "Camera", location: "Studio", revision: 4, modifiedAt: now)
        let remote = GearSnapshot(id: identifier, name: "Camera", location: "Travel Kit", revision: 4, modifiedAt: now.addingTimeInterval(10))
        let result = GearConflictResolver().resolve(local: local, remote: remote)
        print(result.snapshot.location)
        print(result.decision)
    }
}
