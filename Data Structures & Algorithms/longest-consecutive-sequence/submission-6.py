class Solution:
    def longestConsecutive(self, nums: List[int]) -> int:
        hashSet = set(nums)
        seen = set()
        largest = 0

        for num in nums:
            if num - 1 in hashSet:
                continue

            count = 1
            curr = num
            while curr + 1 in hashSet and curr + 1 not in seen:
                count += 1
                curr += 1
                seen.add(curr)
            
            largest = max(count, largest)
        
        return largest
