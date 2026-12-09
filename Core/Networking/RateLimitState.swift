import Foundation
import Combine

@MainActor
final class RateLimitState: ObservableObject {
    static let shared = RateLimitState()
    @Published var isPaused = false

    func pause(until: Date) {
        isPaused = true
        let delay = until.timeIntervalSinceNow
        guard delay > 0 else { isPaused = false; return }
        Task {
            try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
            isPaused = false
        }
    }
}
