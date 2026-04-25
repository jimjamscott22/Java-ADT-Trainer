import SwiftUI

struct StudyView: View {
    @Environment(AppViewModel.self) private var appModel
    @State private var viewModel = StudyViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 22) {
                if let card = viewModel.currentCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(viewModel.progressLabel)
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.secondary)

                        if let topic = appModel.topic(for: card.topicId) {
                            TopicBadge(title: topic.title)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    FlashcardView(
                        card: card,
                        isFlipped: Binding(
                            get: { viewModel.isFlipped },
                            set: { viewModel.isFlipped = $0 }
                        )
                    )

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(StudyRating.allCases) { rating in
                            Button {
                                withAnimation(.snappy) {
                                    viewModel.rateCurrent(rating, appModel: appModel)
                                }
                            } label: {
                                Text(rating.rawValue)
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 14)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(tint(for: rating))
                        }
                    }
                } else {
                    ContentUnavailableView(
                        "All caught up",
                        systemImage: "checkmark.circle",
                        description: Text("No flashcards are due right now. New cards return as their review dates arrive.")
                    )
                }
            }
            .padding()
            .navigationTitle("Study")
            .onAppear {
                viewModel.refresh(from: appModel)
            }
        }
    }

    private func tint(for rating: StudyRating) -> Color {
        switch rating {
        case .again:
            return .red
        case .hard:
            return .orange
        case .good:
            return .blue
        case .easy:
            return .green
        }
    }
}
