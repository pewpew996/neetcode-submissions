class Solution {
    func removeDuplicates(_ nums: inout [Int]) -> Int {
        guard nums.count > 1 else { return 1 }
        var lastKnown: Int?
        var numsRemoved = 0
         for (index, num) in nums.enumerated() {
            if lastKnown == nil {
                lastKnown = num
                continue
            }

            if lastKnown == num {
                nums.remove(at: index - numsRemoved)
                numsRemoved += 1
            } else {
                lastKnown = num
            }
         }

         return nums.count
    }
}
