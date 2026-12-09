import SwiftUI

struct CatalogView: View {
    @StateObject private var vm = CatalogViewModel()
    var body: some View {
        NavigationStack {
            Text("Каталог")
                .navigationTitle("Каталог")
        }
    }
}
