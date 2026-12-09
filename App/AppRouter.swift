@MainActor
final class AppRouter: ObservableObject {
    static let shared = AppRouter()
    @Published var tab = 0
    @Published var pendingQuery: String?
    @Published var pendingGenre: Int?
    @Published var pendingTag: Int?
    @Published var toast: String?

    func openCatalog(query: String? = nil, genre: Int? = nil, tag: Int? = nil) {
        pendingQuery = query
        pendingGenre = genre
        pendingTag = tag
        tab = 1
    }
}
