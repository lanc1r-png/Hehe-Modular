import Foundation

actor RequestGate {
    static let shared = RequestGate()
    @TaskLocal static var background = false

    private var fg = 0
    private var bg = 0
    private var fgWaiting = 0
    private var cooldownUntil = Date.distantPast
    private var lastBG = Date.distantPast

    func acquire(background: Bool) async {
        if !background { fgWaiting += 1 }
        defer { if !background { fgWaiting -= 1 } }
        while true {
            if Task.isCancelled { if background { bg += 1 } else { fg += 1 }; return }
            let now = Date()
            let wait = cooldownUntil.timeIntervalSince(now)
            if wait > 0 {
                try? await Task.sleep(nanoseconds: UInt64(min(wait, 1) * 1_000_000_000))
                continue
            }
            if background {
                if fgWaiting == 0, fg < 3, bg < 1, now.timeIntervalSince(lastBG) > 0.35 {
                    bg += 1; lastBG = now; return
                }
            } else if fg + bg < 4 {
                fg += 1; return
            }
            try? await Task.sleep(nanoseconds: 60_000_000)
        }
    }

    func release(background: Bool) {
        if background { bg = max(0, bg - 1) } else { fg = max(0, fg - 1) }
    }

    func tooMany(retryAfter: Double?) {
        let until = Date().addingTimeInterval(min(max(retryAfter ?? 15, 3), 90))
        guard until > cooldownUntil else { return }
        cooldownUntil = until
        Task { @MainActor in RateLimitState.shared.pause(until: until) }
    }

    static func inBackground<T>(_ work: () async throws -> T) async rethrows -> T {
        try await $background.withValue(true) { try await work() }
    }
}
