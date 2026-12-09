import SwiftUI

struct RootView: View {
    @StateObject private var router = AppRouter.shared
    @ObservedObject private var platform = PlatformSwitcher.shared

    var body: some View {
        TabView(selection: $router.tab) {
            HomeView()
                .tabItem { Label("Главная", systemImage: "house") }
                .tag(0)
            CatalogView()
                .tabItem { Label("Каталог", systemImage: "square.grid.2x2") }
                .tag(1)
            FavoritesView()
                .tabItem { Label("Избранное", systemImage: "heart") }
                .tag(2)
            ProfileView()
                .tabItem { Label("Профиль", systemImage: "person") }
                .tag(3)
        }
        .tint(Theme.accent)
    }
}
