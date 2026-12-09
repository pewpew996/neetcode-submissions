class Solution {
    func merge(_ nums1: inout [Int], _ m: Int, _ nums2: [Int], _ n: Int) {
        var nums1Pointer = 0
        var nums2Pointer = 0
        var placeholderPointer = m
        while nums2Pointer < n {

            if nums1Pointer >= placeholderPointer {
                 nums1[nums1Pointer] = nums2[nums2Pointer]
                 nums2Pointer += 1
                nums1Pointer += 1
            } else if nums2[nums2Pointer] <= nums1[nums1Pointer] {
                nums1.insert(nums2[nums2Pointer], at: nums1Pointer)
                nums1.removeLast()
                nums2Pointer += 1
                placeholderPointer += 1
            } else {
                nums1Pointer += 1
            }
        }
    }
}
