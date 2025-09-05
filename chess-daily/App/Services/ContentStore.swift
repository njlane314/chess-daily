import Foundation

final class ContentStore: ObservableObject {
    @Published var daily: [Puzzle] = []

    init() {
        loadDaily()
    }

    private func loadDaily() {
        // Try loading every JSON in Content/daily folder that is bundled.
        // For simplicity, we load a single known file: 2025-09-05.json
        if let url = Bundle.main.url(forResource: "2025-09-05", withExtension: "json", subdirectory: "daily") {
            do {
                let data = try Data(contentsOf: url)
                let puzzle = try JSONDecoder().decode(Puzzle.self, from: data)
                self.daily = [puzzle]
                return
            } catch {
                print("Failed to load daily puzzle: \(error)")
            }
        }
        // Fallback: embedded sample
        self.daily = [ContentStore.samplePuzzle]
    }

    func todayPuzzle(date: Date = Date()) -> Puzzle? {
        // Return the most recent puzzle <= today by date string, or first
        guard !daily.isEmpty else { return nil }
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let todayStr = formatter.string(from: date)
        let sorted = daily.sorted { $0.date < $1.date }
        if let exact = sorted.last(where: { $0.date <= todayStr }) { return exact }
        return sorted.last
    }

    static let samplePuzzle = Puzzle(
        id: "open-file-doubling-01",
        date: "2025-09-05",
        fen: "r2q1rk1/pp1n1ppp/2p1pn2/3p4/3P1B2/2N1PN2/PPQ2PPP/2KR3R w - - 0 1",
        question: "Pick the best plan",
        facets: ["open-file","rook-doubling","pressure-weakness"],
        options: [
            Option(id: "plan-a", text: "Double rooks on the d-file and invade", facets: ["open-file","rook-doubling","pressure-weakness"]),
            Option(id: "plan-b", text: "Kingside pawn storm", facets: ["pawn-storm","king-safety-risk"]),
            Option(id: "plan-c", text: "Trade your light-squared bishop", facets: ["exchange","reduce-attacking-potential"])
        ],
        correct: "plan-a",
        near: ["plan-c"],
        explain: [
            "plan-a": "Use the open file; d6/d7 are soft, rooks coordinate.",
            "plan-b": "Loosens your king; ignores the core advantage.",
            "plan-c": "Trades your active bishop; helps the defender."
        ]
    )
}
