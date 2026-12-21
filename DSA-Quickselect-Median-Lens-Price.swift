func select(_ values: [Int], rank: Int) -> Int? {
    guard values.indices.contains(rank) else { return nil }
    var a = values
    var low = 0
    var high = a.count - 1
    while low < high {
        let pivot = a[high]
        var boundary = low
        for i in low..<high where a[i] < pivot {
            a.swapAt(i, boundary)
            boundary += 1
        }
        a.swapAt(boundary, high)
        if boundary == rank { return a[boundary] }
        if boundary < rank { low = boundary + 1 }
        else { high = boundary - 1 }
    }
    return a[low]
}

precondition(select([9, 2, 7, 2, 5], rank: 2) == 5)
precondition(select([], rank: 0) == nil)
print(select([120, 80, 250, 100, 150], rank: 2) ?? 0)
