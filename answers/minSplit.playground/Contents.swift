func minSplit(_ amount: Int) -> Int {
    var dp = Array(repeating: -1, count: amount + 1)
    dp[0] = 0
    
    let coins = [1, 5, 10, 20, 50]
    
    for i in 0..<dp.count {
        if dp[i] == -1 { continue }
         
        for coin in coins {
            let nextIndex = i + coin
            if nextIndex >= dp.count { continue }
            
            if dp[i] + 1 < dp[nextIndex] || dp[nextIndex] == -1  {
                dp[nextIndex] = dp[i] + 1
            }
        }
    }
    
    return dp[amount]
}
