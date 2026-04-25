import SwiftUI

struct TopicView: View {
    let topic: Topic

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 10) {
                    TopicBadge(title: topic.category)
                    Text(topic.definition)
                        .font(.body)
                        .foregroundStyle(.primary)
                }

                section("Common Methods") {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(topic.commonMethods) { method in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(method.name)
                                    .font(.headline)
                                Text(method.description)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                section("Time Complexity") {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(topic.timeComplexity.keys.sorted(), id: \.self) { key in
                            HStack {
                                Text(key)
                                    .font(.subheadline.weight(.semibold))
                                Spacer()
                                Text(topic.timeComplexity[key, default: ""])
                                    .font(.subheadline.monospaced())
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                section("Java Pattern") {
                    VStack(alignment: .leading, spacing: 12) {
                        CodeBlockView(code: topic.codeSnippet)
                        Text(topic.codeExplanation)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(topic.title)
        .navigationBarTitleDisplayMode(.large)
    }

    private func section<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title3.bold())
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
