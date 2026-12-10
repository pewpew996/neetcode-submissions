class Solution {
    func isPowerOfTwo(_ n: Int) -> Bool {
        guard n != 0 else {
            return false
        }

        var copy = n

        while copy != 1 {
            if copy % 2 != 0 {
                return false
            }
            copy = copy / 2
        }

        return true
    }
}
