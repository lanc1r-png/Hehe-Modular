import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    var body: some View {
        NavigationStack {
            Text("Главная")
                .navigationTitle("Yume")
        }
    }
}
