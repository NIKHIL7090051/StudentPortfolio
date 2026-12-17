import Foundation
import UIKit

/// Handles local persistence of the student's profile JSON (UserDefaults) and custom avatar image (Documents).
final class ProfileStorageService {
    private let userDefaults: UserDefaults
    private let profileKey = "student_portfolio_saved_profile_v1"
    private let photoFileName = "student_profile_photo.jpg"

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    private var photoFileURL: URL? {
        FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)
            .first?
            .appendingPathComponent(photoFileName)
    }

    /// Loads the saved profile if available, otherwise returns the default sample profile.
    func loadProfile() -> StudentProfile {
        guard let data = userDefaults.data(forKey: profileKey),
              let decoded = try? JSONDecoder().decode(StudentProfile.self, from: data) else {
            return PortfolioData.defaultProfile
        }
        return decoded
    }

    /// Persists the updated student profile as JSON in UserDefaults.
    func saveProfile(_ profile: StudentProfile) throws {
        let encoded = try JSONEncoder().encode(profile)
        userDefaults.set(encoded, forKey: profileKey)
    }

    /// Loads the saved custom profile image from the app's Documents directory.
    func loadProfileImage() -> UIImage? {
        guard let url = photoFileURL,
              FileManager.default.fileExists(atPath: url.path),
              let data = try? Data(contentsOf: url) else {
            return nil
        }
        return UIImage(data: data)
    }

    /// Compresses and saves a custom profile photo locally so it persists across app launches.
    func saveProfileImage(_ image: UIImage) throws {
        guard let url = photoFileURL else { return }
        let resized = Self.downscaledImage(image, maxDimension: 720)
        guard let jpegData = resized.jpegData(compressionQuality: 0.85) else { return }
        try jpegData.write(to: url, options: .atomic)
    }

    /// Removes the custom profile photo so the app falls back to the default avatar.
    func deleteProfileImage() {
        guard let url = photoFileURL,
              FileManager.default.fileExists(atPath: url.path) else { return }
        try? FileManager.default.removeItem(at: url)
    }

    private static func downscaledImage(_ image: UIImage, maxDimension: CGFloat) -> UIImage {
        let size = image.size
        let longestSide = max(size.width, size.height)
        guard longestSide > maxDimension, longestSide > 0 else { return image }

        let scale = maxDimension / longestSide
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}
