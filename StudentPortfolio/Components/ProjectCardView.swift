import SwiftUI

/// Reusable card displaying a project's image, title, short description, tech stack, and optional GitHub badge.
struct ProjectCardView: View {
    let project: ProjectItem

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(project.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 170)
                .frame(maxWidth: .infinity)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.smallCornerRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.smallCornerRadius, style: .continuous)
                        .stroke(AppTheme.border, lineWidth: 1)
                )

            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text(project.title)
                        .font(AppTheme.Typography.cardTitle)
                        .foregroundStyle(AppTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    Spacer(minLength: 8)

                    Text(project.year)
                        .font(AppTheme.Typography.badge)
                        .monospacedDigit()
                        .foregroundStyle(AppTheme.primaryBlue)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(AppTheme.softBlue)
                        .clipShape(Capsule())
                        .fixedSize()
                }

                Text(project.description)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(AppTheme.textSecondary)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(2)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }

            FlowTagLayout(horizontalSpacing: 6, verticalSpacing: 6) {
                ForEach(project.technologies, id: \.self) { tech in
                    TagPill(title: tech)
                }
            }

            HStack(alignment: .center, spacing: 8) {
                Text(project.role)
                    .font(AppTheme.Typography.caption)
                    .foregroundStyle(AppTheme.textSecondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                Spacer(minLength: 8)

                if project.gitHubURL != nil {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left.forwardslash.chevron.right")
                        Text("GitHub")
                    }
                    .font(AppTheme.Typography.buttonSmall)
                    .foregroundStyle(AppTheme.textSecondary)
                    .fixedSize()
                    .padding(.trailing, 4)
                }

                HStack(spacing: 4) {
                    Text("Details")
                    Image(systemName: "chevron.right")
                }
                .font(AppTheme.Typography.buttonSmall)
                .foregroundStyle(AppTheme.primaryBlue)
                .fixedSize()
            }
            .padding(.top, 2)
        }
        .portfolioCard()
    }
}
