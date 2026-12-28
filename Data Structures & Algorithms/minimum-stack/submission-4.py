import math

class MinStack:

    def __init__(self):
        self.stack1 = []
        self.stack2 = []

    def push(self, val: int) -> None:
        self.stack1.append(val)
        if len(self.stack2) != 0:
            stack2Min = min(self.stack2[-1], val)
        else:
            stack2Min = val
        self.stack2.append(stack2Min)

    def pop(self) -> None:
        self.stack1.pop()
        self.stack2.pop()

    def top(self) -> int:
        return self.stack1[-1]

    def getMin(self) -> int:
        return self.stack2[-1]

# stack1 = [-2, 0, 2]
# stack2 = [-2, -2, 2]