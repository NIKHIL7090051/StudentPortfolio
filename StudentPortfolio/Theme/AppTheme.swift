import SwiftUI

/// Centralized color palette, spacing, and surface styling for the Student Portfolio app.
enum AppTheme {
    // MARK: - Colors (White, Blue, Light Gray)
    static let background = Color(red: 0.957, green: 0.965, blue: 0.980)       // #F4F6FA
    static let cardBackground = Color.white                                     // #FFFFFF
    static let secondarySurface = Color(red: 0.925, green: 0.949, blue: 0.984) // #ECF2FB
    static let primaryBlue = Color(red: 0.118, green: 0.392, blue: 0.910)      // #1E64E8
    static let accentBlue = Color(red: 0.231, green: 0.510, blue: 0.965)       // #3B82F6
    static let darkBlue = Color(red: 0.071, green: 0.239, blue: 0.549)         // #123D8C
    static let softBlue = Color(red: 0.898, green: 0.937, blue: 1.000)         // #E5EFFF
    static let textPrimary = Color(red: 0.078, green: 0.106, blue: 0.161)      // #141B29
    static let textSecondary = Color(red: 0.353, green: 0.400, blue: 0.478)    // #5A667A
    static let border = Color(red: 0.886, green: 0.910, blue: 0.941)           // #E2E8F0
    static let trackGray = Color(red: 0.902, green: 0.922, blue: 0.953)        // #E6EBF3

    // MARK: - Gradients
    static let blueGradient = LinearGradient(
        colors: [primaryBlue, accentBlue],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let heroGradient = LinearGradient(
        colors: [darkBlue, primaryBlue, accentBlue],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let onboardingGradientColors: [Color] = [
        Color("GradientTop"),
        Color("GradientBottom")
    ]

    // MARK: - Layout Constants
    static let cardCornerRadius: CGFloat = 18
    static let smallCornerRadius: CGFloat = 12
    static let horizontalPadding: CGFloat = 18
    static let sectionSpacing: CGFloat = 20

    // MARK: - Typography
    enum Typography {
        static let heroTitle = Font.system(.title2, design: .rounded, weight: .bold)
        static let heroSubtitle = Font.system(.subheadline, design: .default, weight: .semibold)
        static let sectionTitle = Font.system(.title3, design: .rounded, weight: .bold)
        static let cardTitle = Font.system(.headline, design: .rounded, weight: .bold)
        static let cardSectionTitle = Font.system(.headline, design: .rounded, weight: .semibold)
        static let cardSubtitle = Font.system(.subheadline, design: .default, weight: .semibold)
        static let body = Font.system(.subheadline, design: .default, weight: .regular)
        static let bodyLong = Font.system(.body, design: .default, weight: .regular)
        static let statValue = Font.system(.title3, design: .rounded, weight: .bold)
        static let button = Font.system(.subheadline, design: .rounded, weight: .semibold)
        static let buttonSmall = Font.system(.caption, design: .rounded, weight: .semibold)
        static let label = Font.system(.caption, design: .default, weight: .semibold)
        static let caption = Font.system(.caption, design: .default, weight: .medium)
        static let captionRegular = Font.system(.caption, design: .default, weight: .regular)
        static let badge = Font.system(.caption, design: .rounded, weight: .semibold)
    }
}

/// Applies the standard rounded white card styling with a subtle light-gray border and soft shadow.
struct PortfolioCardStyle: ViewModifier {
    var padding: CGFloat = 16

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous)
                    .stroke(AppTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

extension View {
    /// Wraps the view inside a consistent white rounded portfolio card.
    func portfolioCard(padding: CGFloat = 16) -> some View {
        modifier(PortfolioCardStyle(padding: padding))
    }
}
