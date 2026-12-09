struct PlayerView: View {
    let episode: EpisodeDetail
    var body: some View {
        Text("Player")
            .navigationTitle(episode.name ?? "Серия")
    }
}
