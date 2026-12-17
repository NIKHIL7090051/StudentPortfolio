# Student Portfolio App (SwiftUI)

A clean, modern, and beginner-friendly iOS Student Portfolio application built with SwiftUI using an MVVM architecture and a white, blue, and light-gray color palette.

## Features

- **Home Screen** — Modern welcome hero card with student profile photo, name, course, college, short introduction, quick stats, academic snapshot, featured project, and an **Edit Profile** button.
- **Functional Edit Profile** — Edit full name, course, college, department, academic year, bio, email, phone number, LinkedIn URL, GitHub URL, and select a profile photo from the iPhone photo library via `PhotosPicker`. Changes are validated and persisted locally (`UserDefaults` + `Documents` JPEG storage) so updates appear immediately across all tabs and survive app restarts.
- **About Me** — Personal introduction, vertical **Education Timeline**, categorized **Skills** with animated progress bars (Programming Languages, Technical Skills, Soft Skills), **Interests**, **Achievements**, and tappable **Certificates** previews.
- **Projects** — Searchable, responsive project cards displaying project images, descriptions, technologies used, highlights, and clickable GitHub links.
- **Contact** — Clickable Email (`mailto:`), Phone (`tel:`), LinkedIn, and GitHub cards with one-tap copy confirmation.

## Requirements

- Xcode 15+ (Swift 5 / iOS 17.0+)
- No third-party dependencies

## Getting Started

1. Open `StudentPortfolio.xcodeproj` in Xcode.
2. Select any iPhone Simulator.
3. Press **Cmd + R** to build and run.
