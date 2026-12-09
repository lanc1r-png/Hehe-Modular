import SwiftUI

struct DetailView: View {
    let anime: Anime

    var body: some View {
        ScrollView {
            Text(anime.displayTitle)
                .font(.title)
        }
        .navigationTitle(anime.cardTitle)
    }
}
