import Foundation
import Observation
import SwiftUI
import UIKit

/// Validation errors returned when saving an edited student profile.
enum ProfileValidationError: LocalizedError, Identifiable {
    case emptyName
    case emptyEmail
    case invalidEmail
    case invalidLinkedInURL
    case invalidGitHubURL
    case persistenceFailed(String)

    var id: String { localizedDescription }

    var errorDescription: String? {
        switch self {
        case .emptyName:
            return "Full name is required."
        case .emptyEmail:
            return "Email address is required."
        case .invalidEmail:
            return "Please enter a valid email address (for example, name@college.edu)."
        case .invalidLinkedInURL:
            return "Please enter a valid LinkedIn URL or leave it blank."
        case .invalidGitHubURL:
            return "Please enter a valid GitHub URL or leave it blank."
        case .persistenceFailed(let reason):
            return "Could not save profile changes: \(reason)"
        }
    }
}

/// Shared observable ViewModel holding the persisted student profile and portfolio sections.
@MainActor
@Observable
final class PortfolioViewModel {
    private let storage: ProfileStorageService
    private var bannerDismissTask: Task<Void, Never>?

    var profile: StudentProfile
    var customProfileImage: UIImage?
    var saveSuccessMessage: String?

    init(storage: ProfileStorageService = ProfileStorageService()) {
        self.storage = storage
        let loadedProfile = storage.loadProfile()
        self.profile = loadedProfile
        self.customProfileImage = loadedProfile.hasCustomPhoto ? storage.loadProfileImage() : nil
    }

    /// Dynamic education timeline whose top entry stays synchronized with the saved profile.
    var educationTimeline: [EducationItem] {
        let currentCollege = EducationItem(
            collegeName: profile.collegeName.isEmpty ? "College Not Specified" : profile.collegeName,
            degree: profile.courseName.isEmpty ? "Degree Program" : profile.courseName,
            department: profile.department.isEmpty ? "General Studies" : profile.department,
            academicYear: profile.academicYear.isEmpty ? "Current" : profile.academicYear,
            gpa: "3.85 / 4.0 GPA",
            highlights: [
                "Relevant Coursework: Mobile App Development, Data Structures, Human-Computer Interaction, Cloud Computing",
                "Lead Organizer of the Campus iOS & Swift Developer Club"
            ]
        )
        return [currentCollege] + PortfolioData.pastEducation
    }

    /// Validates required fields and saves updated profile details + photo to local storage.
    func saveProfile(
        draft: StudentProfile,
        newImage: UIImage?,
        removeCustomImage: Bool
    ) -> Result<Void, ProfileValidationError> {
        var cleaned = draft
        cleaned.fullName = draft.fullName.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.courseName = draft.courseName.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.collegeName = draft.collegeName.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.department = draft.department.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.academicYear = draft.academicYear.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.bio = draft.bio.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.email = draft.email.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.phoneNumber = draft.phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.linkedInURLString = draft.linkedInURLString.trimmingCharacters(in: .whitespacesAndNewlines)
        cleaned.gitHubURLString = draft.gitHubURLString.trimmingCharacters(in: .whitespacesAndNewlines)

        if let validationError = validate(cleaned) {
            return .failure(validationError)
        }

        do {
            if let newImage {
                try storage.saveProfileImage(newImage)
                cleaned.hasCustomPhoto = true
                customProfileImage = newImage
            } else if removeCustomImage {
                storage.deleteProfileImage()
                cleaned.hasCustomPhoto = false
                customProfileImage = nil
            }

            try storage.saveProfile(cleaned)
            profile = cleaned
            showSuccessBanner("Profile updated and saved!")
            return .success(())
        } catch {
            return .failure(.persistenceFailed(error.localizedDescription))
        }
    }

    func dismissSuccessBanner() {
        bannerDismissTask?.cancel()
        withAnimation(.easeOut(duration: 0.2)) {
            saveSuccessMessage = nil
        }
    }

    private func showSuccessBanner(_ message: String) {
        bannerDismissTask?.cancel()
        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            saveSuccessMessage = message
        }
        bannerDismissTask = Task {
            try? await Task.sleep(for: .seconds(3.5))
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.25)) {
                saveSuccessMessage = nil
            }
        }
    }

    private func validate(_ candidate: StudentProfile) -> ProfileValidationError? {
        if candidate.fullName.isEmpty {
            return .emptyName
        }
        if candidate.email.isEmpty {
            return .emptyEmail
        }
        if !Self.isValidEmail(candidate.email) {
            return .invalidEmail
        }
        if !candidate.linkedInURLString.isEmpty && !Self.isValidWebAddress(candidate.linkedInURLString) {
            return .invalidLinkedInURL
        }
        if !candidate.gitHubURLString.isEmpty && !Self.isValidWebAddress(candidate.gitHubURLString) {
            return .invalidGitHubURL
        }
        return nil
    }

    private static func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    private static func isValidWebAddress(_ raw: String) -> Bool {
        guard let url = StudentProfile.normalizedWebURL(from: raw),
              let host = url.host,
              host.contains(".") else {
            return false
        }
        return true
    }
}
