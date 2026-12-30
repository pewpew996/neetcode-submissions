class Solution:
    def climbStairs(self, n: int) -> int:
        memory = [0] * (n + 1)

        def count(n):
            if n <= 3:
                return n

            if memory[n] != 0:
                return memory[n]

            ways = count(n - 1) + count(n - 2)
            memory[n] = ways
            return ways
        
        return count(n)

# n = 4
# 1 + 1 + 1 + 1
# 1 + 2 + 1
# 2 + 1 + 1
# 1 + 1 + 2
# 2 + 2
# 5