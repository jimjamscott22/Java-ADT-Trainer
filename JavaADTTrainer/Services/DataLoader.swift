import Foundation

enum DataLoaderError: LocalizedError {
    case missingResource(String)
    case invalidReference(String)

    var errorDescription: String? {
        switch self {
        case .missingResource(let name):
            return "Could not find \(name) in the app bundle."
        case .invalidReference(let message):
            return message
        }
    }
}

struct DataLoader {
    func loadTopics() throws -> [Topic] {
        try load("topics", as: [Topic].self)
    }

    func loadFlashcards() throws -> [Flashcard] {
        try load("flashcards", as: [Flashcard].self)
    }

    func loadQuizQuestions() throws -> [QuizQuestion] {
        try load("quizzes", as: [QuizQuestion].self)
    }

    func validate(topics: [Topic], flashcards: [Flashcard], quizQuestions: [QuizQuestion]) throws {
        let topicIds = Set(topics.map(\.id))

        for card in flashcards where !topicIds.contains(card.topicId) {
            throw DataLoaderError.invalidReference("Flashcard \(card.id) references missing topic \(card.topicId).")
        }

        for question in quizQuestions {
            guard topicIds.contains(question.topicId) else {
                throw DataLoaderError.invalidReference("Quiz question \(question.id) references missing topic \(question.topicId).")
            }

            guard question.options.count == 4 else {
                throw DataLoaderError.invalidReference("Quiz question \(question.id) must have exactly 4 options.")
            }

            guard question.options.indices.contains(question.correctAnswerIndex) else {
                throw DataLoaderError.invalidReference("Quiz question \(question.id) has an invalid correct answer index.")
            }
        }
    }

    private func load<T: Decodable>(_ resourceName: String, as type: T.Type) throws -> T {
        guard let url = Bundle.main.url(forResource: resourceName, withExtension: "json") else {
            throw DataLoaderError.missingResource("\(resourceName).json")
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
