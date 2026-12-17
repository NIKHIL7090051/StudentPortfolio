import SwiftUI

/// Detailed preview screen for a student certificate.
struct CertificateDetailView: View {
    let certificate: CertificateItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.sectionSpacing) {
                Image(certificate.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous)
                            .stroke(AppTheme.border, lineWidth: 1)
                    )
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)

                VStack(alignment: .leading, spacing: 14) {
                    Text(certificate.title)
                        .font(AppTheme.Typography.heroTitle)
                        .foregroundStyle(AppTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    CertificateMetaRow(
                        icon: "building.columns.fill",
                        label: "Issuing Organization",
                        value: certificate.issuingOrganization
                    )

                    CertificateMetaRow(
                        icon: "calendar",
                        label: "Issue Date",
                        value: certificate.issueDate
                    )

                    CertificateMetaRow(
                        icon: "number",
                        label: "Credential ID",
                        value: certificate.credentialID
                    )
                }
                .portfolioCard()
            }
            .padding(.horizontal, AppTheme.horizontalPadding)
            .padding(.vertical, 16)
        }
        .background(AppTheme.background.ignoresSafeArea())
        .navigationTitle("Certificate")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct CertificateMetaRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(AppTheme.primaryBlue)
                .frame(width: 34, height: 34)
                .background(AppTheme.softBlue)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(AppTheme.Typography.captionRegular)
                    .foregroundStyle(AppTheme.textSecondary)
                Text(value)
                    .font(AppTheme.Typography.cardSubtitle)
                    .monospacedDigit()
                    .foregroundStyle(AppTheme.textPrimary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
