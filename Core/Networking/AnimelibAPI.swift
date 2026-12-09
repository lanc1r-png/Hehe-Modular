import Foundation

actor AnimelibAPI {
    static let shared = AnimelibAPI()

    private init() {}

    func details(slug: String) async throws -> Anime? { nil }
    func episodes(animeID: Int) async throws -> [EpisodeShort] { [] }
}

struct EpisodeShort: Identifiable, Hashable {
    let id: Int
    let name: String?
    let number: Int
}
