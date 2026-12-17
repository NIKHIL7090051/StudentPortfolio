import SwiftUI

/// About screen displaying live personal introduction, education timeline, skills, interests, achievements, and certificates.
struct AboutView: View {
    @Environment(PortfolioViewModel.self) private var viewModel
    @State private var selectedSkillFilter: SkillCategory? = nil

    private var visibleCategories: [SkillCategory] {
        if let selectedSkillFilter {
            return [selectedSkillFilter]
        }
        return SkillCategory.allCases
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppTheme.sectionSpacing) {
                    personalIntroSection
                    educationSection
                    skillsSection
                    interestsSection
                    achievementsSection
                    certificatesSection
                }
                .padding(.horizontal, AppTheme.horizontalPadding)
                .padding(.vertical, 16)
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("About Me")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: CertificateItem.self) { certificate in
                CertificateDetailView(certificate: certificate)
            }
        }
    }

    // MARK: - Personal Introduction
    private var personalIntroSection: some View {
        let student = viewModel.profile

        return VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Personal Introduction", icon: "person.text.rectangle.fill")

            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    ProfileAvatarView(
                        customImage: viewModel.customProfileImage,
                        fallbackAssetName: student.defaultAvatarName,
                        size: 56,
                        borderColor: AppTheme.softBlue,
                        borderWidth: 2
                    )

                    VStack(alignment: .leading, spacing: 3) {
                        Text(student.fullName)
                            .font(AppTheme.Typography.cardTitle)
                            .foregroundStyle(AppTheme.textPrimary)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)

                        if !student.courseName.isEmpty {
                            Text(student.courseName)
                                .font(AppTheme.Typography.caption)
                                .foregroundStyle(AppTheme.primaryBlue)
                                .multilineTextAlignment(.leading)
                                .fixedSize(horizontal: false, vertical: true)
                        }

                        Label(student.location, systemImage: "mappin.and.ellipse")
                            .font(AppTheme.Typography.captionRegular)
                            .foregroundStyle(AppTheme.textSecondary)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                Text(student.bio.isEmpty ? "No bio added yet. Tap Edit Profile on Home to add an introduction." : student.bio)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(AppTheme.textSecondary)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .portfolioCard()
        }
    }

    // MARK: - Education Timeline
    private var educationSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Education Timeline", icon: "graduationcap.fill")
            EducationTimelineView(items: viewModel.educationTimeline)
        }
    }

    // MARK: - Skills
    private var skillsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(
                title: "Skills",
                icon: "chart.bar.fill",
                subtitle: "Proficiency"
            )

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    SkillFilterChip(
                        title: "All",
                        isSelected: selectedSkillFilter == nil
                    ) {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                            selectedSkillFilter = nil
                        }
                    }

                    ForEach(SkillCategory.allCases) { category in
                        SkillFilterChip(
                            title: category.rawValue,
                            isSelected: selectedSkillFilter == category
                        ) {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                selectedSkillFilter = category
                            }
                        }
                    }
                }
            }

            ForEach(visibleCategories) { category in
                let items = PortfolioData.skills.filter { $0.category == category }
                SkillCategoryCard(category: category, skills: items)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
    }

    // MARK: - Interests
    private var interestsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Interests", icon: "heart.fill")

            FlowTagLayout(horizontalSpacing: 8, verticalSpacing: 8) {
                ForEach(viewModel.profile.interests) { interest in
                    TagPill(title: interest.title, icon: interest.icon)
                }
            }
            .portfolioCard()
        }
    }

    // MARK: - Achievements
    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Achievements", icon: "trophy.fill")

            VStack(spacing: 12) {
                ForEach(PortfolioData.achievements) { achievement in
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: achievement.icon)
                            .font(.headline)
                            .foregroundStyle(AppTheme.primaryBlue)
                            .frame(width: 40, height: 40)
                            .background(AppTheme.softBlue)
                            .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))

                        VStack(alignment: .leading, spacing: 4) {
                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                Text(achievement.title)
                                    .font(AppTheme.Typography.cardSubtitle)
                                    .foregroundStyle(AppTheme.textPrimary)
                                    .multilineTextAlignment(.leading)
                                    .fixedSize(horizontal: false, vertical: true)
                                Spacer(minLength: 8)
                                Text(achievement.year)
                                    .font(AppTheme.Typography.badge)
                                    .monospacedDigit()
                                    .foregroundStyle(AppTheme.primaryBlue)
                                    .fixedSize()
                            }

                            Text(achievement.detail)
                                .font(AppTheme.Typography.captionRegular)
                                .foregroundStyle(AppTheme.textSecondary)
                                .multilineTextAlignment(.leading)
                                .lineSpacing(2)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .portfolioCard(padding: 14)
                }
            }
        }
    }

    // MARK: - Certificates
    private var certificatesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(
                title: "Certificates",
                icon: "checkmark.seal.fill",
                subtitle: "Tap to preview"
            )

            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: 220), spacing: 14)],
                spacing: 14
            ) {
                ForEach(PortfolioData.certificates) { certificate in
                    NavigationLink(value: certificate) {
                        CertificateCardView(certificate: certificate)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct SkillFilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTheme.Typography.badge)
                .lineLimit(1)
                .foregroundStyle(isSelected ? .white : AppTheme.textSecondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(isSelected ? AppTheme.primaryBlue : AppTheme.cardBackground)
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .stroke(isSelected ? AppTheme.primaryBlue : AppTheme.border, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
        .fixedSize()
    }
}
