import Foundation

struct ProgressStore {
    private let key = "javaADTTrainer.progressState"

    func load() -> ProgressState {
        guard let data = UserDefaults.standard.data(forKey: key) else {
            return .empty
        }

        do {
            return try JSONDecoder().decode(ProgressState.self, from: data)
        } catch {
            return .empty
        }
    }

    func save(_ progress: ProgressState) {
        guard let data = try? JSONEncoder().encode(progress) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }
}
