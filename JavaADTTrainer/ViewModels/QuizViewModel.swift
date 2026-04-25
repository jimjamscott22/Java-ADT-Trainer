import Foundation
import Observation

@MainActor
@Observable
final class QuizViewModel {
    enum Phase {
        case ready
        case answering
        case finished
    }

    var questions: [QuizQuestion] = []
    var currentIndex = 0
    var selectedAnswerIndex: Int?
    var correctCount = 0
    var missedTopicIds: Set<String> = []
    var phase: Phase = .ready

    var currentQuestion: QuizQuestion? {
        guard questions.indices.contains(currentIndex) else { return nil }
        return questions[currentIndex]
    }

    var isAnswerLocked: Bool {
        selectedAnswerIndex != nil
    }

    var progressLabel: String {
        guard !questions.isEmpty else { return "0 of 0" }
        return "\(currentIndex + 1) of \(questions.count)"
    }

    func start(with allQuestions: [QuizQuestion], questionCount: Int = 10) {
        questions = Array(allQuestions.shuffled().prefix(questionCount))
        currentIndex = 0
        selectedAnswerIndex = nil
        correctCount = 0
        missedTopicIds = []
        phase = questions.isEmpty ? .ready : .answering
    }

    func selectAnswer(_ index: Int) {
        guard selectedAnswerIndex == nil, let currentQuestion else { return }
        selectedAnswerIndex = index

        if index == currentQuestion.correctAnswerIndex {
            correctCount += 1
        } else {
            missedTopicIds.insert(currentQuestion.topicId)
        }
    }

    func advance(appModel: AppViewModel) {
        guard selectedAnswerIndex != nil else { return }

        if currentIndex + 1 < questions.count {
            currentIndex += 1
            selectedAnswerIndex = nil
        } else {
            appModel.recordQuizAttempt(score: correctCount, total: questions.count, missedTopicIds: missedTopicIds)
            phase = .finished
        }
    }

    func reset() {
        phase = .ready
        questions = []
        currentIndex = 0
        selectedAnswerIndex = nil
        correctCount = 0
        missedTopicIds = []
    }
}
