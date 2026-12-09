import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var sections: [String] = []
    @Published var isLoading = true

    func load() async {
        isLoading = true
        // placeholder
        isLoading = false
    }
}
