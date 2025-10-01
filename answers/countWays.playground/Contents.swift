func countWays(n: Int, steps: [Int]) -> Int {
    let size = steps.count
    guard size > 0 else { return 0 }
    guard size > 1 else { return steps[0] + 1 }
    
    var dp = Array(repeating: 0, count: size)
    dp[0] = steps[0]
    dp[1] = 0
    
    if steps[1] == 1 {
        let isFirstStepBroken = steps[0] == 0
        dp[1] = isFirstStepBroken ? 1 : 2
    }
    
    for i in 2..<dp.count {
        guard steps[i] != 0 else { continue }
        dp[i] = dp[i - 1] + dp[i - 2]
        
    }
    
    return dp[size - 1] + dp[size - 2]
}
