import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Главная")
                        .font(.largeTitle.bold())
                        .padding(.horizontal)
                }
            }
            .navigationTitle("Yume")
        }
    }
}
