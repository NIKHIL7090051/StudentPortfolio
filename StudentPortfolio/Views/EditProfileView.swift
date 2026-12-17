import PhotosUI
import SwiftUI
import UIKit

/// Editable profile form allowing students to update their photo, bio, education, and contact info with persistence.
struct EditProfileView: View {
    @Environment(PortfolioViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    @State private var draft: StudentProfile
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var pickedImage: UIImage?
    @State private var removeCustomPhoto = false
    @State private var isLoadingPhoto = false
    @State private var validationError: ProfileValidationError?

    init(initialProfile: StudentProfile) {
        _draft = State(initialValue: initialProfile)
    }

    private var previewCustomImage: UIImage? {
        if let pickedImage {
            return pickedImage
        }
        return removeCustomPhoto ? nil : viewModel.customProfileImage
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    if let validationError {
                        validationBanner(message: validationError.localizedDescription)
                    }

                    photoPickerSection
                    personalInfoSection
                    educationSection
                    contactSection
                    actionButtonsSection
                }
                .padding(.horizontal, AppTheme.horizontalPadding)
                .padding(.vertical, 16)
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundStyle(AppTheme.textSecondary)
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        attemptSave()
                    }
                    .fontWeight(.semibold)
                    .foregroundStyle(AppTheme.primaryBlue)
                }
            }
            .onChange(of: selectedPhotoItem) { _, newItem in
                guard let newItem else { return }
                loadSelectedPhoto(from: newItem)
            }
        }
    }

    // MARK: - Sections
    private var photoPickerSection: some View {
        VStack(spacing: 14) {
            ZStack {
                ProfileAvatarView(
                    customImage: previewCustomImage,
                    fallbackAssetName: draft.defaultAvatarName,
                    size: 98,
                    borderColor: AppTheme.softBlue,
                    borderWidth: 3
                )

                if isLoadingPhoto {
                    Circle()
                        .fill(Color.black.opacity(0.35))
                        .frame(width: 98, height: 98)
                    ProgressView()
                        .tint(.white)
                }
            }

            HStack(spacing: 10) {
                PhotosPicker(
                    selection: $selectedPhotoItem,
                    matching: .images,
                    photoLibrary: .shared()
                ) {
                    Label("Change Photo", systemImage: "photo.on.rectangle.angled")
                        .font(AppTheme.Typography.button)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(AppTheme.primaryBlue)
                        .clipShape(Capsule())
                }

                if previewCustomImage != nil {
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            pickedImage = nil
                            selectedPhotoItem = nil
                            removeCustomPhoto = true
                        }
                    } label: {
                        Label("Use Default", systemImage: "arrow.uturn.backward")
                            .font(AppTheme.Typography.button)
                            .lineLimit(1)
                            .minimumScaleFactor(0.85)
                            .foregroundStyle(AppTheme.primaryBlue)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(AppTheme.softBlue)
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .portfolioCard()
    }

    private var personalInfoSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeaderView(title: "Personal Info", icon: "person.fill")

            LabeledTextField(
                title: "Full Name *",
                placeholder: "Enter your full name",
                icon: "person.text.rectangle",
                text: $draft.fullName
            )

            VStack(alignment: .leading, spacing: 6) {
                Label("Short Introduction / Bio", systemImage: "text.alignleft")
                    .font(AppTheme.Typography.label)
                    .foregroundStyle(AppTheme.textSecondary)

                TextEditor(text: $draft.bio)
                    .font(AppTheme.Typography.body)
                    .lineSpacing(3)
                    .foregroundStyle(AppTheme.textPrimary)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 96)
                    .padding(10)
                    .background(AppTheme.background)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(AppTheme.border, lineWidth: 1)
                    )
            }
        }
        .portfolioCard()
    }

    private var educationSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeaderView(title: "Education Details", icon: "graduationcap.fill")

            LabeledTextField(
                title: "Course Name",
                placeholder: "e.g. B.Tech in Computer Science",
                icon: "book.closed",
                text: $draft.courseName
            )

            LabeledTextField(
                title: "College Name",
                placeholder: "e.g. Pacific Institute of Technology",
                icon: "building.columns",
                text: $draft.collegeName
            )

            LabeledTextField(
                title: "Department",
                placeholder: "e.g. Computer Science & Engineering",
                icon: "cpu",
                text: $draft.department
            )

            LabeledTextField(
                title: "Academic Year",
                placeholder: "e.g. 2023 – 2027 (3rd Year)",
                icon: "calendar",
                text: $draft.academicYear
            )
        }
        .portfolioCard()
    }

    private var contactSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeaderView(title: "Contact & Social Links", icon: "envelope.fill")

            LabeledTextField(
                title: "Email Address *",
                placeholder: "student@college.edu",
                icon: "envelope",
                text: $draft.email,
                keyboardType: .emailAddress,
                autocapitalization: .never,
                disableAutocorrection: true
            )

            LabeledTextField(
                title: "Phone Number",
                placeholder: "+1 (555) 123-4567",
                icon: "phone",
                text: $draft.phoneNumber,
                keyboardType: .phonePad
            )

            LabeledTextField(
                title: "LinkedIn Profile URL",
                placeholder: "https://www.linkedin.com/in/username",
                icon: "link",
                text: $draft.linkedInURLString,
                keyboardType: .URL,
                autocapitalization: .never,
                disableAutocorrection: true
            )

            LabeledTextField(
                title: "GitHub Profile URL",
                placeholder: "https://github.com/username",
                icon: "chevron.left.forwardslash.chevron.right",
                text: $draft.gitHubURLString,
                keyboardType: .URL,
                autocapitalization: .never,
                disableAutocorrection: true
            )
        }
        .portfolioCard()
    }

    private var actionButtonsSection: some View {
        VStack(spacing: 10) {
            Button {
                attemptSave()
            } label: {
                Label("Save Changes", systemImage: "checkmark.circle.fill")
                    .font(AppTheme.Typography.cardSectionTitle)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(AppTheme.primaryBlue)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)

            Button {
                dismiss()
            } label: {
                Text("Cancel")
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.textSecondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(AppTheme.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(AppTheme.border, lineWidth: 1)
                    )
            }
            .buttonStyle(.plain)
        }
        .padding(.bottom, 12)
    }

    // MARK: - Helpers
    private func validationBanner(message: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.red)
            Text(message)
                .font(AppTheme.Typography.body)
                .fontWeight(.medium)
                .foregroundStyle(Color(red: 0.55, green: 0.10, blue: 0.10))
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Spacer()
        }
        .padding(14)
        .background(Color.red.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.red.opacity(0.25), lineWidth: 1)
        )
        .transition(.opacity.combined(with: .move(edge: .top)))
    }

    private func loadSelectedPhoto(from item: PhotosPickerItem) {
        isLoadingPhoto = true
        Task {
            defer { isLoadingPhoto = false }
            if let data = try? await item.loadTransferable(type: Data.self),
               let image = UIImage(data: data) {
                withAnimation(.easeInOut(duration: 0.2)) {
                    pickedImage = image
                    removeCustomPhoto = false
                }
            }
        }
    }

    private func attemptSave() {
        let result = viewModel.saveProfile(
            draft: draft,
            newImage: pickedImage,
            removeCustomImage: removeCustomPhoto
        )

        switch result {
        case .success:
            validationError = nil
            dismiss()
        case .failure(let error):
            withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                validationError = error
            }
        }
    }
}

/// Reusable styled text field used inside EditProfileView.
private struct LabeledTextField: View {
    let title: String
    let placeholder: String
    let icon: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var autocapitalization: TextInputAutocapitalization = .sentences
    var disableAutocorrection: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(title, systemImage: icon)
                .font(AppTheme.Typography.label)
                .foregroundStyle(AppTheme.textSecondary)

            TextField(placeholder, text: $text)
                .font(AppTheme.Typography.body)
                .foregroundStyle(AppTheme.textPrimary)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(autocapitalization)
                .autocorrectionDisabled(disableAutocorrection)
                .padding(.horizontal, 12)
                .padding(.vertical, 11)
                .background(AppTheme.background)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(AppTheme.border, lineWidth: 1)
                )
        }
    }
}
