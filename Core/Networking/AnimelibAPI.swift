import Foundation

actor AnimelibAPI {
    static let shared = AnimelibAPI()
    private init() {}
    func details(slug: String) async throws -> Anime? { nil }
}
