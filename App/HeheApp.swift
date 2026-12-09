import SwiftUI
import AVFoundation

@main
struct HeheApp: App {
    init() {
        BackupManager.restoreOnLaunch()
        _ = Theme.accent
        UITabBar.appearance().unselectedItemTintColor = Theme.mutedUI
        let tabLook = UITabBar.appearance().standardAppearance.copy()
        for item in [tabLook.stackedLayoutAppearance, tabLook.inlineLayoutAppearance, tabLook.compactInlineLayoutAppearance] {
            item.normal.iconColor = Theme.mutedUI
            item.normal.titleTextAttributes = [.foregroundColor: Theme.mutedUI]
        }
        UITabBar.appearance().standardAppearance = tabLook
        UITabBar.appearance().scrollEdgeAppearance = tabLook
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
