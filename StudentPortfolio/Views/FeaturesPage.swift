import SwiftUI

/// Features onboarding page showcasing StudentPortfolio highlights with FeatureCard views.
struct FeaturesPage: View {
    var onGetStarted: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 12)

            VStack(spacing: 8) {
                Text("Features")
                    .font(.system(.largeTitle, design: .rounded, weight: .bold))
                    .foregroundStyle(.white)

                Text("Designed with SwiftUI stacks, cards, and clean typography.")
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(Color.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(spacing: 14) {
                FeatureCard(
                    iconName: "person.crop.circle.badge.checkmark",
                    title: "Editable Student Profile",
                    description: "Update your photo, course, college, bio, and contact links with instant local persistence."
                )

                FeatureCard(
                    iconName: "chart.bar.fill",
                    title: "Education & Skill Bars",
                    description: "Present your academic timeline, categorized skills, achievements, and certificate previews."
                )

                FeatureCard(
                    iconName: "folder.fill.badge.gearshape",
                    title: "Searchable Projects",
                    description: "Explore project tech stacks, key highlights, and direct GitHub repository links."
                )
            }

            Spacer(minLength: 12)

            Button(action: onGetStarted) {
                Label("Open Portfolio", systemImage: "arrow.right.circle.fill")
                    .font(AppTheme.Typography.cardSectionTitle)
                    .foregroundStyle(AppTheme.primaryBlue)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)
            .padding(.bottom, 44)
        }
        .padding(.horizontal, 24)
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

        FeaturesPage(onGetStarted: {})
    }
}
