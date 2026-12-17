import SwiftUI

/// Welcome onboarding page styled after Apple's "Design an interface" SwiftUI tutorial.
struct WelcomePage: View {
    var onContinue: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            ZStack {
                RoundedRectangle(cornerRadius: 32, style: .continuous)
                    .frame(width: 150, height: 150)
                    .foregroundStyle(Color.white.opacity(0.18))
                    .overlay(
                        RoundedRectangle(cornerRadius: 32, style: .continuous)
                            .stroke(Color.white.opacity(0.32), lineWidth: 1)
                    )
                    .shadow(color: Color.black.opacity(0.16), radius: 18, x: 0, y: 10)

                Image(systemName: "graduationcap.fill")
                    .font(.system(size: 68, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .accessibilityHidden(true)

            Text("Welcome to StudentPortfolio")
                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 28)

            Text("Showcase your academic journey, technical skills, projects, and earned certificates in one clean iOS portfolio.")
                .font(.system(.title3, design: .default, weight: .regular))
                .foregroundStyle(Color.white.opacity(0.92))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 12)

            Spacer()

            Button(action: onContinue) {
                HStack(spacing: 8) {
                    Text("See Features")
                    Image(systemName: "arrow.right")
                }
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.primaryBlue)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)
            .padding(.bottom, 44)
        }
        .padding(.horizontal, 28)
    }
}

#Preview {
    ZStack {
        LinearGradient(
            colors: AppTheme.onboardingGradientColors,
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()

        WelcomePage(onContinue: {})
    }
}
