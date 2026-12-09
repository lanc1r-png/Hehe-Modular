import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            Text("Главная")
                .font(.largeTitle.bold())
                .padding()
            Spacer()
        }
        .navigationTitle("Yume")
    }
}
