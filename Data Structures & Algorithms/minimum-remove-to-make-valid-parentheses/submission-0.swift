class Solution {
    
    var stackArray: [(Character, Int)] = [(Character, Int)]()
    
    func minRemoveToMakeValid(_ s: String) -> String {
        var closingParenthesisToRemove = [Int]()
        var stringCopy = s
        for (index,c) in s.enumerated() {
            if c == "(" {
                push((c, index))
            } else if c == ")" {
                if peek()?.0 == "(" {
                    _ = pop()
                } else {
                    // invalid
                    closingParenthesisToRemove.append(index)
                }
            }
        }

        var indicesToRemove = [Int]()
        while closingParenthesisToRemove.count > 0 {
            let removeIndex = closingParenthesisToRemove.popLast()!
            indicesToRemove.append(removeIndex)
            
        }

        while peek() != nil {
            let removeIndex = pop().1
            indicesToRemove.append(removeIndex)
        }

        for index in indicesToRemove.sorted(by: >) {
             let index = stringCopy.index(stringCopy.startIndex, offsetBy: index)
            stringCopy.remove(at: index)
        }

        return stringCopy
    }

    func push(_ c: (Character, Int)) {
        stackArray.append(c)
    }

    func pop() -> (Character, Int) {
        return stackArray.popLast()!
    }

    func peek() -> (Character, Int)? {
        if stackArray.count == 0 {
            return nil
        }
        return stackArray[stackArray.count-1]
    }
}
