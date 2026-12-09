import SwiftUI

struct DetailView: View {
    let anime: Anime
    var body: some View {
        Text(anime.displayTitle)
    }
}
