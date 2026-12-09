final class DownloadManager: ObservableObject {
    static let shared = DownloadManager()
    @Published var queue: [DownloadItem] = []
}
