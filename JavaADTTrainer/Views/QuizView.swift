import SwiftUI

struct QuizView: View {
    @Environment(AppViewModel.self) private var appModel
    @State private var viewModel = QuizViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                switch viewModel.phase {
                case .ready:
                    readyView
                case .answering:
                    questionView
                case .finished:
                    resultView
                }
            }
            .padding()
            .navigationTitle("Quiz")
        }
    }

    private var readyView: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "questionmark.bubble")
                .font(.system(size: 52))
                .foregroundStyle(.tint)
            Text("Test your Java ADT recall")
                .font(.title2.bold())
                .multilineTextAlignment(.center)
            Text("Answer 10 multiple-choice questions. Missed topics are added to your weak-topic list.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button {
                viewModel.start(with: appModel.quizQuestions)
            } label: {
                Label("Start Quiz", systemImage: "play.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
    }

    private var questionView: some View {
        VStack(alignment: .leading, spacing: 18) {
            if let question = viewModel.currentQuestion {
                Text(viewModel.progressLabel)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)

                Text(question.prompt)
                    .font(.title3.bold())

                VStack(spacing: 12) {
                    ForEach(question.options.indices, id: \.self) { index in
                        Button {
                            withAnimation(.snappy) {
                                viewModel.selectAnswer(index)
                            }
                        } label: {
                            HStack {
                                Text(question.options[index])
                                    .font(.body.weight(.medium))
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                answerIcon(for: index, question: question)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                        }
                        .buttonStyle(.plain)
                        .background(answerBackground(for: index, question: question), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(.quaternary, lineWidth: 1)
                        )
                    }
                }

                if viewModel.isAnswerLocked {
                    Text(question.explanation)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.top, 4)

                    Button {
                        withAnimation(.snappy) {
                            viewModel.advance(appModel: appModel)
                        }
                    } label: {
                        Label(viewModel.currentIndex + 1 == viewModel.questions.count ? "Finish" : "Next", systemImage: "arrow.right")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                }
            }

            Spacer()
        }
    }

    private var resultView: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("\(viewModel.correctCount)/\(viewModel.questions.count)")
                .font(.system(size: 54, weight: .bold, design: .rounded))
            Text("Quiz complete")
                .font(.title2.bold())
            Text("Your score was saved. Missed topics will appear in Progress.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button {
                viewModel.reset()
            } label: {
                Label("Take Another Quiz", systemImage: "arrow.clockwise")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
    }

    @ViewBuilder
    private func answerIcon(for index: Int, question: QuizQuestion) -> some View {
        if let selected = viewModel.selectedAnswerIndex {
            if index == question.correctAnswerIndex {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            } else if index == selected {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.red)
            }
        }
    }

    private func answerBackground(for index: Int, question: QuizQuestion) -> Color {
        guard let selected = viewModel.selectedAnswerIndex else {
            return Color(.secondarySystemBackground)
        }

        if index == question.correctAnswerIndex {
            return .green.opacity(0.18)
        }

        if index == selected {
            return .red.opacity(0.18)
        }

        return Color(.secondarySystemBackground)
    }
}
