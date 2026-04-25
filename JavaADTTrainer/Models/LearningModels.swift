import Foundation

struct Topic: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let category: String
    let definition: String
    let commonMethods: [CommonMethod]
    let timeComplexity: [String: String]
    let codeSnippet: String
    let codeExplanation: String
}

struct CommonMethod: Identifiable, Codable, Hashable {
    var id: String { name }
    let name: String
    let description: String
}

struct Flashcard: Identifiable, Codable, Hashable {
    let id: String
    let topicId: String
    let question: String
    let answer: String
}

struct QuizQuestion: Identifiable, Codable, Hashable {
    let id: String
    let topicId: String
    let prompt: String
    let options: [String]
    let correctAnswerIndex: Int
    let explanation: String
}

enum StudyRating: String, Codable, CaseIterable, Identifiable {
    case again = "Again"
    case hard = "Hard"
    case good = "Good"
    case easy = "Easy"

    var id: String { rawValue }
}

struct QuizAttempt: Identifiable, Codable, Hashable {
    let id: UUID
    let date: Date
    let score: Int
    let total: Int

    var percentage: Int {
        guard total > 0 else { return 0 }
        return Int((Double(score) / Double(total) * 100).rounded())
    }
}

struct ProgressState: Codable, Equatable {
    var cardsStudied: Int = 0
    var quizAttempts: [QuizAttempt] = []
    var weakTopicIds: Set<String> = []
    var studyRatings: [String: StudyRating] = [:]
    var dueDates: [String: Date] = [:]
    var dailyStreak: Int = 0
    var lastStudyDate: Date?

    static let empty = ProgressState()
}
