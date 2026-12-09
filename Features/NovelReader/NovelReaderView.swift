struct NovelReaderView: View {
    let novel: Anime
    let chapters: [NovelChapter]
    @State private var pages: [NovelPage] = []
    @State private var current = 0
    var body: some View {
        ZStack {
            Theme.base.ignoresSafeArea()
            if pages.isEmpty {
                ProgressView()
            } else {
                TabView(selection: $current) {
                    ForEach(pages) { page in
                        pageView(page)
                            .tag(page.id)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
        }
        .task { await load() }
    }
    @ViewBuilder private func pageView(_ page: NovelPage) -> some View {
        switch page {
        case .text(_, let attr):
            Text(AttributedString(attr))
                .padding()
        case .image(_, let url):
            RemoteImage(url: url, maxPixel: 1200)
        }
    }
    private func load() async {
        // full pagination logic is in the local file
    }
}
