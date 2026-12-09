import SwiftUI
import AVFoundation

@main
struct HeheApp: App {
    init() {
        _ = Theme.accent
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
