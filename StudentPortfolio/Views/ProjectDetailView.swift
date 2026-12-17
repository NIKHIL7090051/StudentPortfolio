import SwiftUI

/// Detailed view for an individual project showing preview image, description, technologies, highlights, and optional GitHub link.
struct ProjectDetailView: View {
    let project: ProjectItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.sectionSpacing) {
                Image(project.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 220)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous)
                            .stroke(AppTheme.border, lineWidth: 1)
                    )

                VStack(alignment: .leading, spacing: 10) {
                    FlowTagLayout(horizontalSpacing: 8, verticalSpacing: 8) {
                        TagPill(title: project.role, icon: "person.fill")
                        TagPill(title: project.year, icon: "calendar")
                    }

                    Text(project.title)
                        .font(AppTheme.Typography.heroTitle)
                        .foregroundStyle(AppTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(project.description)
                        .font(AppTheme.Typography.bodyLong)
                        .foregroundStyle(AppTheme.textSecondary)
                        .multilineTextAlignment(.leading)
                        .lineSpacing(4)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .portfolioCard()

                VStack(alignment: .leading, spacing: 12) {
                    SectionHeaderView(title: "Technologies Used", icon: "cpu.fill")

                    FlowTagLayout(horizontalSpacing: 8, verticalSpacing: 8) {
                        ForEach(project.technologies, id: \.self) { tech in
                            TagPill(title: tech)
                        }
                    }
                    .portfolioCard()
                }

                if !project.highlights.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        SectionHeaderView(title: "Key Highlights", icon: "checkmark.seal.fill")

                        VStack(alignment: .leading, spacing: 10) {
                            ForEach(project.highlights, id: \.self) { point in
                                HStack(alignment: .top, spacing: 10) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.subheadline)
                                        .foregroundStyle(AppTheme.primaryBlue)
                                        .padding(.top, 2)

                                    Text(point)
                                        .font(AppTheme.Typography.body)
                                        .foregroundStyle(AppTheme.textSecondary)
                                        .multilineTextAlignment(.leading)
                                        .lineSpacing(2)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                        .portfolioCard()
                    }
                }

                if let gitHubURL = project.gitHubURL {
                    Link(destination: gitHubURL) {
                        HStack {
                            Label("View Repository on GitHub", systemImage: "chevron.left.forwardslash.chevron.right")
                                .font(AppTheme.Typography.button)
                                .multilineTextAlignment(.leading)
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                        }
                        .foregroundStyle(.white)
                        .padding(16)
                        .background(AppTheme.primaryBlue)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius, style: .continuous))
                    }
                }
            }
            .padding(.horizontal, AppTheme.horizontalPadding)
            .padding(.vertical, 16)
        }
        .background(AppTheme.background.ignoresSafeArea())
        .navigationTitle(project.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
