import Foundation

/// Persisted student profile model supporting Codable local storage and live edits.
struct StudentProfile: Codable, Equatable {
    var fullName: String
    var courseName: String
    var collegeName: String
    var department: String
    var academicYear: String
    var bio: String
    var email: String
    var phoneNumber: String
    var linkedInURLString: String
    var gitHubURLString: String
    var defaultAvatarName: String
    var hasCustomPhoto: Bool
    var location: String
    var interests: [StudentInterest]

    /// Normalized LinkedIn URL ready for clickable links.
    var linkedInURL: URL? {
        Self.normalizedWebURL(from: linkedInURLString)
    }

    /// Normalized GitHub URL ready for clickable links.
    var gitHubURL: URL? {
        Self.normalizedWebURL(from: gitHubURLString)
    }

    /// Clickable `mailto:` URL for the student's email address.
    var mailtoURL: URL? {
        let trimmed = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        return URL(string: "mailto:\(trimmed)")
    }

    /// Clickable `tel:` URL for the student's phone number.
    var phoneURL: URL? {
        let allowed = CharacterSet(charactersIn: "+0123456789")
        let filtered = phoneNumber.unicodeScalars.filter { allowed.contains($0) }
        let digits = String(String.UnicodeScalarView(filtered))
        guard !digits.isEmpty else { return nil }
        return URL(string: "tel:\(digits)")
    }

    /// Ensures a web URL string includes `https://` when a scheme is omitted.
    static func normalizedWebURL(from raw: String) -> URL? {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        if trimmed.lowercased().hasPrefix("http://") || trimmed.lowercased().hasPrefix("https://") {
            return URL(string: trimmed)
        }
        return URL(string: "https://\(trimmed)")
    }
}

/// Represents a personal interest or hobby shown in the About Me section.
struct StudentInterest: Identifiable, Hashable, Codable {
    var id = UUID()
    let title: String
    let icon: String
}

/// Represents an academic degree or school record in the education timeline.
struct EducationItem: Identifiable, Hashable {
    let id = UUID()
    let collegeName: String
    let degree: String
    let department: String
    let academicYear: String
    let gpa: String
    let highlights: [String]
}

/// Groups skills into programming languages, technical skills, and soft skills.
enum SkillCategory: String, CaseIterable, Identifiable {
    case programmingLanguage = "Programming Languages"
    case technical = "Technical Skills"
    case soft = "Soft Skills"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .programmingLanguage: return "chevron.left.forwardslash.chevron.right"
        case .technical: return "wrench.and.screwdriver.fill"
        case .soft: return "person.2.fill"
        }
    }
}

/// Represents an individual skill with a proficiency value for progress display.
struct SkillItem: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let category: SkillCategory
    let proficiency: Double
    let icon: String
}

/// Represents a student software or design project.
struct ProjectItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let technologies: [String]
    let imageName: String
    let role: String
    let year: String
    let gitHubURL: URL?
    let highlights: [String]
}

/// Represents an academic or extracurricular achievement.
struct AchievementItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let detail: String
    let year: String
    let icon: String
}

/// Represents an earned certificate with an image preview.
struct CertificateItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let issuingOrganization: String
    let issueDate: String
    let credentialID: String
    let imageName: String
}
