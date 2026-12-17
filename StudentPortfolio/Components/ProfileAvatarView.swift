import SwiftUI
import UIKit

/// Reusable circular student avatar that renders either a user-selected gallery photo or the bundled sample avatar.
struct ProfileAvatarView: View {
    let customImage: UIImage?
    let fallbackAssetName: String
    var size: CGFloat = 84
    var borderColor: Color = .white.opacity(0.9)
    var borderWidth: CGFloat = 3

    var body: some View {
        Group {
            if let customImage {
                Image(uiImage: customImage)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(fallbackAssetName)
                    .resizable()
                    .scaledToFill()
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay(
            Circle()
                .stroke(borderColor, lineWidth: borderWidth)
        )
        .shadow(color: Color.black.opacity(0.12), radius: 8, x: 0, y: 4)
    }
}
