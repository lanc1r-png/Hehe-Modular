struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @ObservedObject private var favMeta = FavMetaStore.shared
    private func favStatus(_ a: Anime) -> ListStatus? {
        FavoritesStore.current.contains(a) ? favMeta.status(a) : nil
    }

    /// «Лучшее по рейтингу»: лента обложек с местом, чтобы не сливалось со списком «Сейчас читают»
    private func rankedRail(_ list: [Anime]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 10) {
                ForEach(Array(list.enumerated()), id: \.element.id) { i, a in
                    VStack(alignment: .leading, spacing: 6) {
                        RemoteImage(url: a.imageURL, maxPixel: 280)
                            .frame(width: 110, height: 160)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        Text(a.cardTitle)
                            .font(.caption.weight(.medium))
                            .lineLimit(2)
                    }
                    .frame(width: 110)
                }
            }
            .padding(.horizontal, 16)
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
