import SwiftUI
import UIKit

/// Contact screen reflecting the latest saved Email, Phone, LinkedIn, and GitHub details with clickable actions.
struct ContactView: View {
    @Environment(PortfolioViewModel.self) private var viewModel
    @State private var copiedEmail = false
    @State private var copiedPhone = false

    var body: some View {
        let student = viewModel.profile

        NavigationStack {
            ScrollView {
                VStack(spacing: AppTheme.sectionSpacing) {
                    headerCard(for: student)
                    contactLinksSection(for: student)
                }
                .padding(.horizontal, AppTheme.horizontalPadding)
                .padding(.vertical, 16)
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("Contact")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Header Card
    private func headerCard(for student: StudentProfile) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 14) {
                ProfileAvatarView(
                    customImage: viewModel.customProfileImage,
                    fallbackAssetName: student.defaultAvatarName,
                    size: 62,
                    borderColor: AppTheme.softBlue,
                    borderWidth: 2
                )

                VStack(alignment: .leading, spacing: 4) {
                    Text("Connect with \(student.fullName)")
                        .font(AppTheme.Typography.sectionTitle)
                        .foregroundStyle(AppTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Open to iOS internships, student collaborations, and tech projects.")
                        .font(AppTheme.Typography.body)
                        .foregroundStyle(AppTheme.textSecondary)
                        .multilineTextAlignment(.leading)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .portfolioCard()
    }

    // MARK: - Contact Channels
    private func contactLinksSection(for student: StudentProfile) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Reach Out", icon: "paperplane.fill")

            // Email Card with clickable mailto + copy action
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    ContactIconBadge(icon: "envelope.fill")

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Email Address")
                            .font(AppTheme.Typography.caption)
                            .foregroundStyle(AppTheme.textSecondary)
                        Text(student.email)
                            .font(AppTheme.Typography.cardSubtitle)
                            .foregroundStyle(AppTheme.textPrimary)
                            .multilineTextAlignment(.leading)
                            .lineLimit(2)
                            .truncationMode(.middle)
                            .minimumScaleFactor(0.9)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer()
                }

                HStack(spacing: 10) {
                    if let mailURL = student.mailtoURL {
                        Link(destination: mailURL) {
                            Label("Send Email", systemImage: "paperplane.fill")
                                .font(AppTheme.Typography.buttonSmall)
                                .lineLimit(1)
                                .minimumScaleFactor(0.85)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(AppTheme.primaryBlue)
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        }
                    }

                    Button {
                        UIPasteboard.general.string = student.email
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                            copiedEmail = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            withAnimation {
                                copiedEmail = false
                            }
                        }
                    } label: {
                        Label(
                            copiedEmail ? "Copied!" : "Copy",
                            systemImage: copiedEmail ? "checkmark" : "doc.on.doc"
                        )
                        .font(AppTheme.Typography.buttonSmall)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                        .foregroundStyle(AppTheme.primaryBlue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(AppTheme.softBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
            .portfolioCard()

            // Phone Card (shown when phone number is set)
            if !student.phoneNumber.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        ContactIconBadge(icon: "phone.fill")

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Phone Number")
                                .font(AppTheme.Typography.caption)
                                .foregroundStyle(AppTheme.textSecondary)
                            Text(student.phoneNumber)
                                .font(AppTheme.Typography.cardSubtitle)
                                .monospacedDigit()
                                .foregroundStyle(AppTheme.textPrimary)
                                .multilineTextAlignment(.leading)
                                .fixedSize(horizontal: false, vertical: true)
                        }

                        Spacer()
                    }

                    HStack(spacing: 10) {
                        if let phoneURL = student.phoneURL {
                            Link(destination: phoneURL) {
                                Label("Call", systemImage: "phone.arrow.up.right")
                                    .font(AppTheme.Typography.buttonSmall)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(AppTheme.primaryBlue)
                                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            }
                        }

                        Button {
                            UIPasteboard.general.string = student.phoneNumber
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                                copiedPhone = true
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                withAnimation {
                                    copiedPhone = false
                                }
                            }
                        } label: {
                            Label(
                                copiedPhone ? "Copied!" : "Copy",
                                systemImage: copiedPhone ? "checkmark" : "doc.on.doc"
                            )
                            .font(AppTheme.Typography.buttonSmall)
                            .lineLimit(1)
                            .minimumScaleFactor(0.85)
                            .foregroundStyle(AppTheme.primaryBlue)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(AppTheme.softBlue)
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .portfolioCard()
            }

            // LinkedIn Card
            if let linkedInURL = student.linkedInURL {
                Link(destination: linkedInURL) {
                    ContactLinkRow(
                        icon: "person.crop.rectangle.stack.fill",
                        title: "LinkedIn Profile",
                        subtitle: student.linkedInURLString
                    )
                }
                .buttonStyle(.plain)
            }

            // GitHub Card
            if let gitHubURL = student.gitHubURL {
                Link(destination: gitHubURL) {
                    ContactLinkRow(
                        icon: "chevron.left.forwardslash.chevron.right",
                        title: "GitHub Profile",
                        subtitle: student.gitHubURLString
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct ContactIconBadge: View {
    let icon: String

    var body: some View {
        Image(systemName: icon)
            .font(.headline)
            .foregroundStyle(AppTheme.primaryBlue)
            .frame(width: 44, height: 44)
            .background(AppTheme.softBlue)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

private struct ContactLinkRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 12) {
            ContactIconBadge(icon: icon)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(AppTheme.Typography.caption)
                    .foregroundStyle(AppTheme.textSecondary)
                Text(subtitle)
                    .font(AppTheme.Typography.cardSubtitle)
                    .foregroundStyle(AppTheme.textPrimary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .truncationMode(.middle)
                    .minimumScaleFactor(0.9)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            Image(systemName: "arrow.up.right.square")
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.primaryBlue)
        }
        .portfolioCard()
    }
}
