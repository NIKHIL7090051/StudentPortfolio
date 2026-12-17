import SwiftUI

/// Reusable section title with an SF Symbol icon badge and optional trailing subtitle.
struct SectionHeaderView: View {
    let title: String
    let icon: String
    var subtitle: String? = nil

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Image(systemName: icon)
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.primaryBlue)
                .frame(width: 30, height: 30)
                .background(AppTheme.softBlue)
                .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))

            Text(title)
                .font(AppTheme.Typography.sectionTitle)
                .foregroundStyle(AppTheme.textPrimary)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 8)

            if let subtitle {
                Text(subtitle)
                    .font(AppTheme.Typography.caption)
                    .foregroundStyle(AppTheme.textSecondary)
                    .lineLimit(1)
                    .fixedSize()
            }
        }
    }
}
