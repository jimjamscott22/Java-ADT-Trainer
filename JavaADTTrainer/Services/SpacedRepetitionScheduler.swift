import Foundation

struct SpacedRepetitionScheduler {
    func nextDueDate(for rating: StudyRating, from date: Date = .now) -> Date {
        let calendar = Calendar.current

        switch rating {
        case .again:
            return calendar.date(byAdding: .minute, value: 10, to: date) ?? date
        case .hard:
            return calendar.date(byAdding: .day, value: 1, to: date) ?? date
        case .good:
            return calendar.date(byAdding: .day, value: 3, to: date) ?? date
        case .easy:
            return calendar.date(byAdding: .day, value: 7, to: date) ?? date
        }
    }
}
