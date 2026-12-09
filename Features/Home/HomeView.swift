import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @ObservedObject private var favMeta = FavMetaStore.shared
    private func favStatus(_ a: Anime) -> ListStatus? {
        FavoritesStore.current.contains(a) ? favMeta.status(a) : nil
    }

    private func rankedRail(_ list: [Anime]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .top, spacing: 12) {
                ForEach(Array(list.enumerated()), id: \.element.id) { i, a in
                    TitleLink(anime: a) {
                        PosterCard(anime: a, width: 128, showVotes: true)
                    }
                    .buttonStyle(.pressable)
                }
            }
            .padding(.horizontal, 14)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Главная")
                        .font(.largeTitle.bold())
                        .padding(.horizontal)
                    rankedRail(vm.continueWatching)
                }
            }
            .navigationTitle("Yume")
        }
    }
}
