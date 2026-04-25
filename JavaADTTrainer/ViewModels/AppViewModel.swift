import Foundation
import Observation

@MainActor
@Observable
final class AppViewModel {
    var topics: [Topic] = []
    var flashcards: [Flashcard] = []
    var quizQuestions: [QuizQuestion] = []
    var progress: ProgressState = .empty
    var loadError: String?

    private let dataLoader: DataLoader
    private let progressStore: ProgressStore
    private let scheduler: SpacedRepetitionScheduler

    init(
        dataLoader: DataLoader = DataLoader(),
        progressStore: ProgressStore = ProgressStore(),
        scheduler: SpacedRepetitionScheduler = SpacedRepetitionScheduler()
    ) {
        self.dataLoader = dataLoader
        self.progressStore = progressStore
        self.scheduler = scheduler
    }

    func load() {
        do {
            let loadedTopics = try dataLoader.loadTopics()
            let loadedFlashcards = try dataLoader.loadFlashcards()
            let loadedQuestions = try dataLoader.loadQuizQuestions()
            try dataLoader.validate(
                topics: loadedTopics,
                flashcards: loadedFlashcards,
                quizQuestions: loadedQuestions
            )

            topics = loadedTopics
            flashcards = loadedFlashcards
            quizQuestions = loadedQuestions
            progress = progressStore.load()
            loadError = nil
        } catch {
            loadError = error.localizedDescription
        }
    }

    func topic(for id: String) -> Topic? {
        topics.first { $0.id == id }
    }

    func dueFlashcards(on date: Date = .now) -> [Flashcard] {
        flashcards.filter { card in
            guard let dueDate = progress.dueDates[card.id] else { return true }
            return dueDate <= date
        }
    }

    func recordStudy(card: Flashcard, rating: StudyRating) {
        progress.cardsStudied += 1
        progress.studyRatings[card.id] = rating
        progress.dueDates[card.id] = scheduler.nextDueDate(for: rating)

        if rating == .again || rating == .hard {
            progress.weakTopicIds.insert(card.topicId)
        } else {
            progress.weakTopicIds.remove(card.topicId)
        }

        updateDailyStreak()
        persist()
    }

    func recordQuizAttempt(score: Int, total: Int, missedTopicIds: Set<String>) {
        let attempt = QuizAttempt(id: UUID(), date: .now, score: score, total: total)
        progress.quizAttempts.insert(attempt, at: 0)
        progress.quizAttempts = Array(progress.quizAttempts.prefix(10))

        for topicId in missedTopicIds {
            progress.weakTopicIds.insert(topicId)
        }

        updateDailyStreak()
        persist()
    }

    private func updateDailyStreak(date: Date = .now) {
        let calendar = Calendar.current

        guard let lastStudyDate = progress.lastStudyDate else {
            progress.dailyStreak = 1
            progress.lastStudyDate = date
            return
        }

        if calendar.isDate(lastStudyDate, inSameDayAs: date) {
            progress.lastStudyDate = date
            return
        }

        if let yesterday = calendar.date(byAdding: .day, value: -1, to: date),
           calendar.isDate(lastStudyDate, inSameDayAs: yesterday) {
            progress.dailyStreak += 1
        } else {
            progress.dailyStreak = 1
        }

        progress.lastStudyDate = date
    }

    private func persist() {
        progressStore.save(progress)
    }
}
