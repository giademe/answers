func sumOfDigits(_ start: Int, _ end: Int) -> Int {
    guard start <= end else { return 0 }
    var sum = 0
    
    for num in start...end {
        var num = num
        
        while num != 0 {
            sum += num % 10
            num /= 10
        }

    }
    
    return sum
}
