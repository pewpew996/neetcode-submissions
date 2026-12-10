class Solution {
    func suggestedProducts(_ products: [String], _ searchWord: String) -> [[String]] {
        var searchString = ""
        var returnArray = [[String]]()

        for c in searchWord {
            searchString += String(c)

            let results = products.filter{ $0.hasPrefix(searchString) }

            returnArray.append(Array(results.sorted().prefix(3)))
        }
        

        return returnArray
    }
}
