func zeros(N: Int) -> Int {
    var zeros = 0
    var n = N
    while n >= 5 {
        n /= 5
        zeros += n
    }
    return zeros
}
