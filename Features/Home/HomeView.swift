struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @ObservedObject private var favMeta = FavMetaStore.shared
    private func favStatus(_ a: Anime) -> ListStatus? {
        FavoritesStore.current.contains(a) ? favMeta.status(a) : nil
    }

    /// «Лучшее по рейтингу»: лента обложек с местом, чтобы не сливалось со списком «Сейчас читают»
    private func rankedRail(_ list: [Anime]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .top, spacing: 12) {
                ForEach(Array(list.enumerated()), id: \.element.id) { i, a in
                    TitleLink(anime: a) {
                        PosterCard(anime: a, width: 128, showVotes: true)
                            .overlay(alignment: .topLeading) {
                                Text("\(i + 1)")
                                    .font(.system(size: 15, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.white)
                                    .frame(minWidth: 28, minHeight: 28)
                                    .background {
                                        if i < 3 {
                                            Circle().fill(LinearGradient(colors: [Theme.accent, Theme.accent2], startPoint: .top, endPoint: .bottom))
                                        } else {
                                            Circle().fill(Color.black.opacity(0.7))
                                        }
                                    }
                                    .overlay(Circle().stroke(Color.white.opacity(0.35), lineWidth: 0.6))
                                    .padding(6)
                            }
                            .overlay(alignment: .topTrailing) {
                                if let st = favStatus(a) { StatusBadge(status: st, book: LibSite.current.isBook) }
                            }
                    }
                    .buttonStyle(.pressable)
                }
            }
            .padding(.horizontal, 14)
        }
    }
    // ... full content continues - this is a truncated version for the call, full is local
}
