import SwiftUI

struct HomeView: View {
    @Environment(AppViewModel.self) private var appModel

    var body: some View {
        NavigationStack {
            Group {
                if let loadError = appModel.loadError {
                    ContentUnavailableView("Could not load lessons", systemImage: "exclamationmark.triangle", description: Text(loadError))
                } else {
                    List {
                        Section {
                            ForEach(appModel.topics) { topic in
                                NavigationLink {
                                    TopicView(topic: topic)
                                } label: {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(topic.title)
                                            .font(.headline)
                                        Text(topic.definition)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                            .lineLimit(2)
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                        } header: {
                            Text("Topic Library")
                        }

                        Section("Code Patterns") {
                            ForEach(appModel.topics.prefix(4)) { topic in
                                NavigationLink {
                                    TopicView(topic: topic)
                                } label: {
                                    VStack(alignment: .leading, spacing: 6) {
                                        TopicBadge(title: topic.category)
                                        Text(topic.codeExplanation)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Java ADT Trainer")
        }
    }
}
