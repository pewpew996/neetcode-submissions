class Solution:
    def isValid(self, s: str) -> bool:
        dic = {")": "(", "}": "{", "]": "["}
        stack = []

        for char in s:
            if char in "([{":
                stack.append(char)
            else:
                if len(stack) == 0 or stack[-1] != dic[char]:
                    return False
                else:
                    stack.pop()
        
        return True if len(stack) == 0 else False