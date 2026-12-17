import SwiftUI

/// Home screen showcasing the latest saved student profile, Edit Profile action, quick shortcuts, and highlights.
struct HomeView: View {
    @Environment(PortfolioViewModel.self) private var viewModel
    @Binding var selectedTab: PortfolioTab

    @State private var isShowingEditProfile = false
    @State private var appeared = false

    private let featuredProject = PortfolioData.projects.first

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppTheme.sectionSpacing) {
                    if let successMessage = viewModel.saveSuccessMessage {
                        saveSuccessBanner(message: successMessage)
                    }

                    welcomeHeroCard
                        .opacity(appeared ? 1 : 0)
                        .offset(y: appeared ? 0 : 14)

                    quickStatsRow
                        .opacity(appeared ? 1 : 0)
                        .offset(y: appeared ? 0 : 18)

                    if let primaryEducation = viewModel.educationTimeline.first {
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeaderView(
                                title: "Academic Snapshot",
                                icon: "graduationcap.fill"
                            )
                            EducationCardView(item: primaryEducation)
                        }
                        .opacity(appeared ? 1 : 0)
                        .offset(y: appeared ? 0 : 22)
                    }

                    if let featuredProject {
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeaderView(
                                title: "Featured Project",
                                icon: "sparkles",
                                subtitle: "Tap to inspect"
                            )

                            NavigationLink(value: featuredProject) {
                                ProjectCardView(project: featuredProject)
                            }
                            .buttonStyle(.plain)
                        }
                        .opacity(appeared ? 1 : 0)
                        .offset(y: appeared ? 0 : 26)
                    }
                }
                .padding(.horizontal, AppTheme.horizontalPadding)
                .padding(.vertical, 16)
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("Portfolio")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        UserDefaults.standard.set(false, forKey: "hasCompletedOnboarding")
                    } label: {
                        Label("Welcome", systemImage: "sparkles")
                            .font(AppTheme.Typography.button)
                    }
                    .tint(AppTheme.primaryBlue)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingEditProfile = true
                    } label: {
                        Label("Edit Profile", systemImage: "pencil")
                            .labelStyle(.titleAndIcon)
                            .font(AppTheme.Typography.button)
                    }
                    .tint(AppTheme.primaryBlue)
                }
            }
            .sheet(isPresented: $isShowingEditProfile) {
                EditProfileView(initialProfile: viewModel.profile)
            }
            .navigationDestination(for: ProjectItem.self) { project in
                ProjectDetailView(project: project)
            }
            .onAppear {
                withAnimation(.spring(response: 0.55, dampingFraction: 0.85)) {
                    appeared = true
                }
            }
        }
    }

    // MARK: - Save Success Banner
    private func saveSuccessBanner(message: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: "checkmark.circle.fill")
                .font(AppTheme.Typography.cardSectionTitle)
                .foregroundStyle(Color(red: 0.09, green: 0.55, blue: 0.30))

            Text(message)
                .font(AppTheme.Typography.cardSubtitle)
                .foregroundStyle(Color(red: 0.07, green: 0.38, blue: 0.21))
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)

            Spacer()

            Button {
                viewModel.dismissSuccessBanner()
            } label: {
                Image(systemName: "xmark")
                    .font(AppTheme.Typography.label)
                    .foregroundStyle(Color(red: 0.09, green: 0.55, blue: 0.30))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color(red: 0.90, green: 0.98, blue: 0.93))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color(red: 0.65, green: 0.88, blue: 0.74), lineWidth: 1)
        )
        .transition(.move(edge: .top).combined(with: .opacity))
    }

    // MARK: - Hero Welcome Card
    private var welcomeHeroCard: some View {
        let student = viewModel.profile

        return VStack(alignment: .leading, spacing: 16) {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 10) {
                    welcomeBadge
                    Spacer(minLength: 8)
                    editProfileCapsuleButton
                }

                VStack(alignment: .leading, spacing: 8) {
                    welcomeBadge
                    editProfileCapsuleButton
                }
            }

            HStack(alignment: .center, spacing: 16) {
                ProfileAvatarView(
                    customImage: viewModel.customProfileImage,
                    fallbackAssetName: student.defaultAvatarName,
                    size: 84
                )

                VStack(alignment: .leading, spacing: 5) {
                    Text(student.fullName)
                        .font(AppTheme.Typography.heroTitle)
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    if !student.courseName.isEmpty {
                        Text(student.courseName)
                            .font(AppTheme.Typography.heroSubtitle)
                            .foregroundStyle(Color.white.opacity(0.95))
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    if !student.collegeName.isEmpty {
                        HStack(alignment: .firstTextBaseline, spacing: 6) {
                            Image(systemName: "building.columns.fill")
                            Text(student.collegeName)
                        }
                        .font(AppTheme.Typography.caption)
                        .foregroundStyle(Color.white.opacity(0.92))
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.top, 1)
                    }
                }
            }

            if !student.bio.isEmpty {
                Text(student.bio)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(Color.white.opacity(0.95))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineSpacing(4)
            }

            HStack(spacing: 10) {
                Button {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        selectedTab = .projects
                    }
                } label: {
                    Label("View Projects", systemImage: "folder.fill")
                        .font(AppTheme.Typography.button)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .foregroundStyle(AppTheme.primaryBlue)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 11)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                Button {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        selectedTab = .contact
                    }
                } label: {
                    Label("Contact Me", systemImage: "envelope.fill")
                        .font(AppTheme.Typography.button)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 11)
                        .background(Color.white.opacity(0.18))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(Color.white.opacity(0.35), lineWidth: 1)
                        )
                }
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.heroGradient)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: AppTheme.primaryBlue.opacity(0.24), radius: 14, x: 0, y: 8)
    }

    private var welcomeBadge: some View {
        HStack(spacing: 6) {
            Image(systemName: "hand.wave.fill")
            Text("Welcome to My Portfolio")
        }
        .font(AppTheme.Typography.badge)
        .lineLimit(1)
        .minimumScaleFactor(0.85)
        .foregroundStyle(Color.white.opacity(0.96))
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color.white.opacity(0.18))
        .clipShape(Capsule())
    }

    private var editProfileCapsuleButton: some View {
        Button {
            isShowingEditProfile = true
        } label: {
            Label("Edit Profile", systemImage: "pencil")
                .font(AppTheme.Typography.buttonSmall)
                .lineLimit(1)
                .foregroundStyle(AppTheme.primaryBlue)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(.white)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .fixedSize()
    }

    // MARK: - Quick Stats Row
    private var quickStatsRow: some View {
        HStack(spacing: 12) {
            StatTileButton(
                count: "\(PortfolioData.projects.count)",
                label: "Projects",
                icon: "folder.fill"
            ) {
                withAnimation { selectedTab = .projects }
            }

            StatTileButton(
                count: "\(PortfolioData.skills.count)",
                label: "Skills",
                icon: "star.fill"
            ) {
                withAnimation { selectedTab = .about }
            }

            StatTileButton(
                count: "\(PortfolioData.certificates.count)",
                label: "Certificates",
                icon: "checkmark.seal.fill"
            ) {
                withAnimation { selectedTab = .about }
            }
        }
    }
}

private struct StatTileButton: View {
    let count: String
    let label: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.primaryBlue)

                Text(count)
                    .font(AppTheme.Typography.statValue)
                    .monospacedDigit()
                    .foregroundStyle(AppTheme.textPrimary)

                Text(label)
                    .font(AppTheme.Typography.caption)
                    .foregroundStyle(AppTheme.textSecondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 6)
            .padding(.vertical, 14)
            .background(AppTheme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(AppTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 3)
        }
        .buttonStyle(.plain)
    }
}
