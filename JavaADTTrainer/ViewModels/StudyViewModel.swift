import Foundation
import Observation

@MainActor
@Observable
final class StudyViewModel {
    var cards: [Flashcard] = []
    var currentIndex = 0
    var isFlipped = false

    var currentCard: Flashcard? {
        guard cards.indices.contains(currentIndex) else { return nil }
        return cards[currentIndex]
    }

    var progressLabel: String {
        guard !cards.isEmpty else { return "0 of 0" }
        return "\(currentIndex + 1) of \(cards.count)"
    }

    func refresh(from appModel: AppViewModel) {
        cards = appModel.dueFlashcards()
        currentIndex = min(currentIndex, max(cards.count - 1, 0))
        isFlipped = false
    }

    func rateCurrent(_ rating: StudyRating, appModel: AppViewModel) {
        guard let currentCard else { return }
        appModel.recordStudy(card: currentCard, rating: rating)
        cards.remove(at: currentIndex)

        if currentIndex >= cards.count {
            currentIndex = max(cards.count - 1, 0)
        }

        isFlipped = false
    }
}
