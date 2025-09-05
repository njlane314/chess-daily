import Foundation

struct ShareGrid {
    static func text(puzzle: Puzzle, attempts: [Attempt]) -> String {
        let dateStr = puzzle.date
        let header = "Chess Daily " + dateStr + " " + solvedAttempts(attempts: attempts)
        let rows = attempts.map { attempt in
            switch attempt.result {
            case .correct: return "🟩"
            case .near:    return "🟨"
            case .miss:    return "⬜️"
            }
        }.joined()
        return header + "\n" + rows
    }

    private static func solvedAttempts(attempts: [Attempt]) -> String {
        if let idx = attempts.firstIndex(where: { $0.result == .correct }) {
            return "\(idx + 1)/5"
        }
        return "X/5"
    }
}
