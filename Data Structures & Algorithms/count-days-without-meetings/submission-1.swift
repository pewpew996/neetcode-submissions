class Solution {
    func countDays(_ days: Int, _ meetings: [[Int]]) -> Int {
        let sortedMeetings = meetings.sorted {
            $0[0] < $1[0]
        }

        var lastCovered = 0
        var freeDays = 0

        for meeting in sortedMeetings {
            let start = meeting[0]
            let end = meeting[1]

            if start > lastCovered + 1 {
                freeDays += start - lastCovered - 1
            }

            lastCovered = max(lastCovered, end)
        }

        freeDays += days - lastCovered

        return freeDays
    }
}