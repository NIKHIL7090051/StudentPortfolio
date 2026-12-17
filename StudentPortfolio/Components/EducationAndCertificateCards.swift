import SwiftUI

/// Reusable card representing an education entry with college, degree, department, and year.
struct EducationCardView: View {
    let item: EducationItem

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "graduationcap.fill")
                    .font(.title3)
                    .foregroundStyle(AppTheme.primaryBlue)
                    .frame(width: 42, height: 42)
                    .background(AppTheme.softBlue)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.collegeName)
                        .font(AppTheme.Typography.cardTitle)
                        .foregroundStyle(AppTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("\(item.degree) • \(item.department)")
                        .font(AppTheme.Typography.cardSubtitle)
                        .foregroundStyle(AppTheme.primaryBlue)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 12) {
                            Label(item.academicYear, systemImage: "calendar")
                                .fixedSize()
                            Label(item.gpa, systemImage: "rosette")
                                .fixedSize()
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Label(item.academicYear, systemImage: "calendar")
                            Label(item.gpa, systemImage: "rosette")
                        }
                    }
                    .font(AppTheme.Typography.caption)
                    .monospacedDigit()
                    .foregroundStyle(AppTheme.textSecondary)
                    .padding(.top, 2)
                }
            }

            if !item.highlights.isEmpty {
                Divider()
                    .padding(.vertical, 2)

                VStack(alignment: .leading, spacing: 6) {
                    ForEach(item.highlights, id: \.self) { highlight in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.caption)
                                .foregroundStyle(AppTheme.primaryBlue)
                                .padding(.top, 2)
                            Text(highlight)
                                .font(.caption)
                                .foregroundStyle(AppTheme.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
            }
        }
        .portfolioCard()
    }
}

/// Renders a vertical education timeline connecting each academic milestone.
struct EducationTimelineView: View {
    let items: [EducationItem]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                HStack(alignment: .top, spacing: 14) {
                    VStack(spacing: 0) {
                        Circle()
                            .fill(index == 0 ? AppTheme.primaryBlue : AppTheme.accentBlue.opacity(0.6))
                            .frame(width: 14, height: 14)
                            .overlay(
                                Circle()
                                    .stroke(AppTheme.softBlue, lineWidth: 4)
                            )
                            .padding(.top, 18)

                        if index < items.count - 1 {
                            Rectangle()
                                .fill(AppTheme.border)
                                .frame(width: 2)
                                .frame(maxHeight: .infinity)
                        }
                    }
                    .frame(width: 20)

                    EducationCardView(item: item)
                        .padding(.bottom, index < items.count - 1 ? 14 : 0)
                }
            }
        }
    }
}

/// Reusable card for displaying a certificate thumbnail, title, and issuing organization.
struct CertificateCardView: View {
    let certificate: CertificateItem

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(certificate.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .frame(maxWidth: .infinity)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.smallCornerRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.smallCornerRadius, style: .continuous)
                        .stroke(AppTheme.border, lineWidth: 1)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(certificate.title)
                    .font(AppTheme.Typography.cardSubtitle)
                    .foregroundStyle(AppTheme.textPrimary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

                HStack(spacing: 6) {
                    Image(systemName: "building.columns.fill")
                        .font(AppTheme.Typography.caption)
                        .foregroundStyle(AppTheme.primaryBlue)
                    Text(certificate.issuingOrganization)
                        .font(AppTheme.Typography.caption)
                        .foregroundStyle(AppTheme.textSecondary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                }

                HStack(alignment: .firstTextBaseline) {
                    Text(certificate.issueDate)
                        .font(AppTheme.Typography.captionRegular)
                        .monospacedDigit()
                        .foregroundStyle(AppTheme.textSecondary)
                    Spacer(minLength: 8)
                    Label("View", systemImage: "arrow.up.right")
                        .font(AppTheme.Typography.buttonSmall)
                        .foregroundStyle(AppTheme.primaryBlue)
                        .fixedSize()
                }
                .padding(.top, 2)
            }
        }
        .portfolioCard(padding: 12)
    }
}
