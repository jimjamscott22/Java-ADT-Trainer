import Foundation
import Observation

@MainActor
@Observable
final class ProgressViewModel {
    var cardsStudied: Int = 0
    var dailyStreak: Int = 0
    var recentQuizAttempts: [QuizAttempt] = []
    var weakTopics: [Topic] = []

    func refresh(from appModel: AppViewModel) {
        cardsStudied = appModel.progress.cardsStudied
        dailyStreak = appModel.progress.dailyStreak
        recentQuizAttempts = appModel.progress.quizAttempts
        weakTopics = appModel.topics.filter { appModel.progress.weakTopicIds.contains($0.id) }
    }
}
