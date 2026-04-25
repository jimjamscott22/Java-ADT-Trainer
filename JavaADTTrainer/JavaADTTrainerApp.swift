import SwiftUI

@main
struct JavaADTTrainerApp: App {
    @State private var appModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }

                StudyView()
                    .tabItem {
                        Label("Study", systemImage: "rectangle.stack")
                    }

                QuizView()
                    .tabItem {
                        Label("Quiz", systemImage: "checklist")
                    }

                ProgressView()
                    .tabItem {
                        Label("Progress", systemImage: "chart.bar")
                    }
            }
            .environment(appModel)
            .task {
                appModel.load()
            }
        }
    }
}
