/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func inorderTraversal(_ root: TreeNode?) -> [Int] {
        if root == nil {
            return []
        }
        var output = [Int]()
        recursiveInorderTraversal(root: root, output: &output)

        return output
    }

    func recursiveInorderTraversal(root: TreeNode?, output: inout [Int]) {
        guard let root = root else { return }

        if let left = root.left {
            recursiveInorderTraversal(root: left, output: &output)
        }

        output.append(root.val)

        if let right = root.right {
            recursiveInorderTraversal(root: right, output: &output)
        }
    }
}
