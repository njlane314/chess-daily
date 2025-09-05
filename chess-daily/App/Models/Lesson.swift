import Foundation

public struct Option: Identifiable, Codable, Hashable {
    public let id: String
    public let text: String
    public let facets: [String]
}

public struct Puzzle: Identifiable, Codable, Hashable {
    public let id: String
    public let date: String      // YYYY-MM-DD
    public let fen: String
    public let question: String
    public let facets: [String]  // target facets for 'green' feedback
    public let options: [Option]
    public let correct: String
    public let near: [String]    // option ids that count as 'near'
    public let explain: [String:String]
}

public enum AttemptResult: String, Codable {
    case correct, near, miss
}

public struct Attempt: Identifiable, Codable {
    public let id = UUID()
    public let optionId: String
    public let result: AttemptResult
}
