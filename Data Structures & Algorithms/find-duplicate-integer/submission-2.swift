class Solution {
    func findDuplicate(_ nums: [Int]) -> Int {
       var histoGram = Array(repeating: 0, count: nums.count)

       for num in nums {
        if histoGram[num] == 1 {
            return num
        }
        histoGram[num] = 1
       }
       return -1 
    }
}
