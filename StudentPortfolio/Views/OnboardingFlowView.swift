import SwiftUI

/// Paged onboarding flow combining WelcomePage and FeaturesPage over a full-screen gradient,
/// matching Apple's "Design an interface" SwiftUI tutorial.
struct OnboardingFlowView: View {
    @State private var currentPage = 0
    var onFinish: () -> Void

    var body: some View {
        ZStack(alignment: .topTrailing) {
            TabView(selection: $currentPage) {
                WelcomePage {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                        currentPage = 1
                    }
                }
                .tag(0)

                FeaturesPage(onGetStarted: onFinish)
                    .tag(1)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))

            Button("Skip", action: onFinish)
                .font(AppTheme.Typography.button)
                .foregroundStyle(Color.white.opacity(0.92))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.16))
                .clipShape(Capsule())
                .padding(.top, 16)
                .padding(.trailing, 20)
        }
        .background {
            LinearGradient(
                colors: AppTheme.onboardingGradientColors,
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        }
        .foregroundStyle(.white)
    }
}

#Preview {
    OnboardingFlowView(onFinish: {})
}
