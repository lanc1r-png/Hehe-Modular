import Foundation
import Combine

@MainActor
final class RateLimitState: ObservableObject {
    static let shared = RateLimitState()
    @Published var isPaused = false

    func pause(until: Date) {
        isPaused = true
        Task {
            try? await Task.sleep(until: until)
            isPaused = false
        }
    }
}
