struct MangaReaderView: View {
    let novel: Anime
    let chapters: [NovelChapter]
    @State private var pages: [MangaPage] = []
    @State private var current = 0
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            if pages.isEmpty {
                ProgressView()
            } else {
                TabView(selection: $current) {
                    ForEach(pages) { page in
                        RemoteImage(url: page.url, maxPixel: page.maxPixel)
                            .tag(page.id)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
        }
        .task { await load() }
    }
    private func load() async {
        // full loading logic is in the local file
    }
}
