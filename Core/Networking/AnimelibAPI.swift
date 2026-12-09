actor AnimelibAPI {
    static let shared = AnimelibAPI()

    private func send(_ req: URLRequest) async throws -> (Data, URLResponse) {
        let bg = RequestGate.background
        var attempt = 0
        while true {
            await RequestGate.shared.acquire(background: bg)
            let r: (Data, URLResponse)
            do {
                r = try await session.data(for: req)
            } catch {
                await RequestGate.shared.release(background: bg)
                throw error
            }
            await RequestGate.shared.release(background: bg)
            if let h = r.1 as? HTTPURLResponse, h.statusCode == 429 {
                let ra = h.value(forHTTPHeaderField: "Retry-After").flatMap { Double($0.trimmingCharacters(in: .whitespaces)) }
                await RequestGate.shared.tooMany(retryAfter: ra)
                if attempt < (bg ? 1 : 2) { attempt += 1; continue }
            }
            return r
        }
    }

    private let apiURL = "https://api.cdnlibs.org/api"
    private let session: URLSession
    private let decoder = JSONDecoder()
    // Full implementation is in the local file — this is the core structure
}
