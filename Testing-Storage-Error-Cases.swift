enum StorageError: Error, Equatable {
    case invalidSize
    case insufficientSpace
}

func remainingSpace(capacity: Int, requested: Int) throws -> Int {
    guard capacity >= 0, requested > 0 else { throw StorageError.invalidSize }
    guard requested <= capacity else { throw StorageError.insufficientSpace }
    return capacity - requested
}

func expectError(_ expected: StorageError, requested: Int) {
    do {
        _ = try remainingSpace(capacity: 100, requested: requested)
        preconditionFailure("Expected an error")
    } catch let error as StorageError {
        precondition(error == expected)
    } catch {
        preconditionFailure("Unexpected error")
    }
}

expectError(.invalidSize, requested: 0)
expectError(.insufficientSpace, requested: 101)
let remaining = try remainingSpace(capacity: 100, requested: 100)
precondition(remaining == 0)
print("Storage tests passed")
