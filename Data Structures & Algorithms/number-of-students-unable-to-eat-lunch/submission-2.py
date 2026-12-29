from collections import deque

class Solution:
    def countStudents(self, students: List[int], sandwiches: List[int]) -> int:
        students = deque(students)
        sandwiches = deque(sandwiches)
        count = 0

        while len(sandwiches) > 0:
            if students[0] == sandwiches[0]:
                students.popleft()
                sandwiches.popleft()
                count = 0
            else:
                temp = students.popleft()
                students.append(temp)
                count += 1

            if count == len(students):
                break

        return len(students)