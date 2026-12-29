class MyStack:

    def __init__(self):
        self.q1 = deque()
        self.q2 = deque()

    def push(self, x: int) -> None:
        self.q1.append(x)

    def pop(self) -> int:
        while self.q1:
            self.q2.append(self.q1.popleft())
        while len(self.q2) > 1:
            self.q1.append(self.q2.popleft())
        return self.q2.popleft()

    def top(self) -> int:
        while self.q1:
            self.q2.append(self.q1.popleft())
        while len(self.q2) > 1:
            self.q1.append(self.q2.popleft())
        temp = self.q2.popleft()
        self.q1.append(temp)
        return temp

    def empty(self) -> bool:
        return len(self.q1) == 0
        


# Your MyStack object will be instantiated and called as such:
# obj = MyStack()
# obj.push(x)
# param_2 = obj.pop()
# param_3 = obj.top()
# param_4 = obj.empty()

# q1 = [2, 5, 3, 7]
# q2 = []