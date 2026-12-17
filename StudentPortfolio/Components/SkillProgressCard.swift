import SwiftUI

/// Displays a group of skills inside a clean rounded card with animated progress bars.
struct SkillCategoryCard: View {
    let category: SkillCategory
    let skills: [SkillItem]
    @State private var animateBars = false

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: category.icon)
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.primaryBlue)
                Text(category.rawValue)
                    .font(AppTheme.Typography.cardSectionTitle)
                    .foregroundStyle(AppTheme.textPrimary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(spacing: 14) {
                ForEach(skills) { skill in
                    SkillProgressRow(skill: skill, animate: animateBars)
                }
            }
        }
        .portfolioCard()
        .onAppear {
            withAnimation(.easeOut(duration: 0.75)) {
                animateBars = true
            }
        }
    }
}

/// Single skill row with SF Symbol icon, skill name, percentage, and progress bar.
private struct SkillProgressRow: View {
    let skill: SkillItem
    let animate: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Image(systemName: skill.icon)
                    .font(AppTheme.Typography.label)
                    .foregroundStyle(AppTheme.primaryBlue)
                    .frame(width: 20)

                Text(skill.name)
                    .font(AppTheme.Typography.cardSubtitle)
                    .foregroundStyle(AppTheme.textPrimary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Spacer(minLength: 8)

                Text("\(Int(skill.proficiency * 100))%")
                    .font(AppTheme.Typography.label)
                    .foregroundStyle(AppTheme.textSecondary)
                    .monospacedDigit()
                    .fixedSize()
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(AppTheme.trackGray)
                        .frame(height: 8)

                    Capsule()
                        .fill(AppTheme.blueGradient)
                        .frame(
                            width: animate ? max(0, geometry.size.width * skill.proficiency) : 0,
                            height: 8
                        )
                }
            }
            .frame(height: 8)
        }
    }
}
