import SwiftUI

@main
struct StudentPortfolioApp: App {
    @State private var viewModel = PortfolioViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
        }
    }
}
