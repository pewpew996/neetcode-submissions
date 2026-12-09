class Solution {
    func isPowerOfFour(_ n: Int) -> Bool {
        var temp = n
        if n == 0 {
            return false
        }

        while temp != 1 {
            if temp % 4 != 0 {
                return false
            }
            temp = temp / 4
        }

        return true
    }
}
