import SwiftUI

/// Reusable onboarding feature card modeled after Apple's "Design an interface" SwiftUI tutorial.
struct FeatureCard: View {
    let iconName: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            Image(systemName: iconName)
                .font(.system(.title, design: .rounded, weight: .semibold))
                .frame(width: 50)
                .foregroundStyle(.white)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(AppTheme.Typography.cardTitle)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Text(description)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(Color.white.opacity(0.9))
                    .multilineTextAlignment(.leading)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color.white.opacity(0.16))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(Color.white.opacity(0.24), lineWidth: 1)
                )
        }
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

        FeatureCard(
            iconName: "person.2.crop.square.stack.fill",
            title: "Live Editable Profile",
            description: "Customize your photo, academic details, bio, and social links anytime."
        )
        .padding()
    }
}
