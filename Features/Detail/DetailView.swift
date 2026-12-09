import SwiftUI

struct DetailView: View {
    let anime: Anime
    @StateObject private var vm: DetailViewModel

    init(anime: Anime) {
        self.anime = anime
        _vm = StateObject(wrappedValue: DetailViewModel(anime: anime))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                RemoteImage(url: anime.posterURL, maxPixel: 800)
                    .frame(height: 280)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                Text(anime.displayTitle)
                    .font(.title.bold())
                if let summary = anime.summary {
                    Text(summary)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
        }
        .navigationTitle(anime.cardTitle)
        .navigationBarTitleDisplayMode(.inline)
        .task { await vm.load() }
    }
}
