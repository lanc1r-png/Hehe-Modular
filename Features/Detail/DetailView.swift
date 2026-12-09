import SwiftUI

struct DetailView: View {
    let anime: Anime
    @StateObject private var vm: DetailViewModel
    @State private var selected: EpisodeDetail?
    @State private var showComments = false
    @State private var showBookmark = false
    @ObservedObject private var progress = ProgressStore.shared
    @State private var expanded = false
    @ObservedObject private var favorites = FavoritesStore.shared
    private let autoContinue: Bool
    @State private var didAutoContinue = false

    init(anime: Anime, autoContinue: Bool = false) {
        _vm = StateObject(wrappedValue: DetailViewModel(anime: anime))
        self.autoContinue = autoContinue
    }

    var body: some View {
        ScrollView {
            Text(anime.displayTitle)
                .font(.title)
        }
        .navigationTitle(anime.cardTitle)
    }
}
