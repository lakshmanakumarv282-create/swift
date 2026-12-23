func gcd(_ a: Int, _ b: Int) -> Int {
    precondition(a >= 0 && b >= 0)
    var x = a
    var y = b
    while y != 0 {
        (x, y) = (y, x % y)
    }
    return x
}
func aspectRatio(width: Int, height: Int) -> (Int, Int)? {
    guard width > 0 && height > 0 else { return nil }
    let divisor = gcd(width, height)
    return (width / divisor, height / divisor)
}
let ratio = aspectRatio(width: 1920, height: 1080)
precondition(ratio?.0 == 16 && ratio?.1 == 9)
precondition(aspectRatio(width: 0, height: 10) == nil)
if let ratio = ratio { print("\(ratio.0):\(ratio.1)") }
