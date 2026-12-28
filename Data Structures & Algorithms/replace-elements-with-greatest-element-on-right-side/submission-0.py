class Solution:
    def replaceElements(self, arr: List[int]) -> List[int]:
        largest = arr[-1]
        for i in range(len(arr) - 2, -1, -1):
            temp = arr[i]
            arr[i] = largest
            largest = max(temp, largest)
        arr[-1] = -1
        return arr