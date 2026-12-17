import SwiftUI

/// Tabs available in the bottom navigation bar.
enum PortfolioTab: Hashable {
    case home
    case about
    case projects
    case contact
}

/// Root view providing the bottom TabView navigation across Home, About, Projects, and Contact.
struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var selectedTab: PortfolioTab = .home

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                mainTabView
                    .transition(.opacity.combined(with: .scale(scale: 0.98)))
            } else {
                OnboardingFlowView {
                    withAnimation(.easeInOut(duration: 0.35)) {
                        hasCompletedOnboarding = true
                    }
                }
                .transition(.opacity)
            }
        }
        .preferredColorScheme(hasCompletedOnboarding ? .light : .dark)
    }

    private var mainTabView: some View {
        TabView(selection: $selectedTab) {
            HomeView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(PortfolioTab.home)

            AboutView()
                .tabItem {
                    Label("About", systemImage: "person.fill")
                }
                .tag(PortfolioTab.about)

            ProjectsView()
                .tabItem {
                    Label("Projects", systemImage: "folder.fill")
                }
                .tag(PortfolioTab.projects)

            ContactView()
                .tabItem {
                    Label("Contact", systemImage: "envelope.fill")
                }
                .tag(PortfolioTab.contact)
        }
        .tint(AppTheme.primaryBlue)
    }
}

#Preview {
    ContentView()
        .environment(PortfolioViewModel())
}
