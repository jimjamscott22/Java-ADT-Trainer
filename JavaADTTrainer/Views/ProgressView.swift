import SwiftUI

struct ProgressView: View {
    @Environment(AppViewModel.self) private var appModel
    @State private var viewModel = ProgressViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 12) {
                        ProgressMetricView(title: "Cards studied", value: "\(viewModel.cardsStudied)", systemImage: "rectangle.stack")
                        ProgressMetricView(title: "Daily streak", value: "\(viewModel.dailyStreak)", systemImage: "flame")
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                    .listRowBackground(Color.clear)
                }

                Section("Recent Quiz Scores") {
                    if viewModel.recentQuizAttempts.isEmpty {
                        Text("No quiz attempts yet.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(viewModel.recentQuizAttempts) { attempt in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("\(attempt.score) of \(attempt.total)")
                                        .font(.headline)
                                    Text(attempt.date, style: .date)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text("\(attempt.percentage)%")
                                    .font(.title3.bold())
                            }
                        }
                    }
                }

                Section("Weak Topics") {
                    if viewModel.weakTopics.isEmpty {
                        Text("No weak topics yet. Missed quiz answers and hard flashcards will appear here.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(viewModel.weakTopics) { topic in
                            NavigationLink {
                                TopicView(topic: topic)
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(topic.title)
                                        .font(.headline)
                                    Text(topic.definition)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(2)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Progress")
            .onAppear {
                viewModel.refresh(from: appModel)
            }
        }
    }
}
