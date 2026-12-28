class Solution:
    def calPoints(self, operations: List[str]) -> int:
        total = 0
        stack = []
        for char in operations:
            if char == "+":
                stack.append(stack[-1] + stack[-2])
                total += stack[-1]
            elif char == "C":
                deleted = stack.pop()
                total -= deleted
            elif char == "D":
                stack.append(2 * stack[-1])
                total += stack[-1]
            else:
                stack.append(int(char))
                total += stack[-1]
        return total