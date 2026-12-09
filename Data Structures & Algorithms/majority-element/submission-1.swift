class Solution {
    func majorityElement(_ nums: [Int]) -> Int {
        var histoGram = [Int: Int]()
        var max = 0
        var returnNum = 0

        for num in nums {
            let localMax: Int
            if let frequency = histoGram[num] {
                localMax = frequency + 1
            } else {
                histoGram[num] = 1
                localMax = 1
            }

            histoGram[num] = localMax
                if localMax > max {
                    max = localMax
                    returnNum = num
                }
        }

        return returnNum
    }
}
