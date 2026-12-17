import Foundation

/// Sample portfolio data used as defaults and customizable demo content.
enum PortfolioData {
    static let defaultProfile = StudentProfile(
        fullName: "Aarav Mehta",
        courseName: "B.Tech in Computer Science",
        collegeName: "Pacific Institute of Technology",
        department: "Computer Science & Engineering",
        academicYear: "2023 – 2027 (3rd Year)",
        bio: "I am a Computer Science student passionate about crafting clean, user-friendly iOS apps with Swift and SwiftUI. I love solving everyday campus problems through thoughtful design, reliable engineering, and continuous learning.",
        email: "aarav.mehta@pacifictech.edu",
        phoneNumber: "+1 (408) 555-0194",
        linkedInURLString: "https://www.linkedin.com/in/aaravmehta-dev",
        gitHubURLString: "https://github.com/aaravmehta",
        defaultAvatarName: "student_avatar",
        hasCustomPhoto: false,
        location: "San Jose, CA",
        interests: [
            StudentInterest(title: "iOS UI Design", icon: "iphone"),
            StudentInterest(title: "Open Source", icon: "chevron.left.forwardslash.chevron.right"),
            StudentInterest(title: "Hackathons", icon: "trophy.fill"),
            StudentInterest(title: "Tech Blogging", icon: "doc.text.fill"),
            StudentInterest(title: "Photography", icon: "camera.fill")
        ]
    )

    static let pastEducation: [EducationItem] = [
        EducationItem(
            collegeName: "Westview Senior Secondary School",
            degree: "High School Diploma",
            department: "Science & Mathematics",
            academicYear: "2021 – 2023",
            gpa: "94.6% Aggregate",
            highlights: [
                "First place in Annual Science & Coding Fair",
                "Student Council Technology Representative"
            ]
        )
    ]

    static let skills: [SkillItem] = [
        // Programming Languages
        SkillItem(name: "Swift", category: .programmingLanguage, proficiency: 0.90, icon: "swift"),
        SkillItem(name: "Python", category: .programmingLanguage, proficiency: 0.84, icon: "terminal.fill"),
        SkillItem(name: "Java", category: .programmingLanguage, proficiency: 0.78, icon: "cup.and.saucer.fill"),
        SkillItem(name: "SQL", category: .programmingLanguage, proficiency: 0.74, icon: "cylinder.split.1x2.fill"),

        // Technical Skills
        SkillItem(name: "SwiftUI & UIKit", category: .technical, proficiency: 0.88, icon: "iphone.gen3"),
        SkillItem(name: "Xcode & Instruments", category: .technical, proficiency: 0.82, icon: "hammer.fill"),
        SkillItem(name: "REST APIs & JSON", category: .technical, proficiency: 0.85, icon: "network"),
        SkillItem(name: "Git & GitHub", category: .technical, proficiency: 0.86, icon: "arrow.triangle.branch"),

        // Soft Skills
        SkillItem(name: "Team Collaboration", category: .soft, proficiency: 0.92, icon: "person.3.fill"),
        SkillItem(name: "Problem Solving", category: .soft, proficiency: 0.90, icon: "lightbulb.fill"),
        SkillItem(name: "Technical Presentation", category: .soft, proficiency: 0.84, icon: "mic.fill"),
        SkillItem(name: "Time Management", category: .soft, proficiency: 0.87, icon: "clock.fill")
    ]

    static let projects: [ProjectItem] = [
        ProjectItem(
            title: "CampusHub Companion",
            description: "An all-in-one campus companion iOS app helping students track class schedules, assignment deadlines, and club events with clean calendar reminders.",
            technologies: ["SwiftUI", "SwiftData", "UserNotifications", "Charts"],
            imageName: "project_campus_hub",
            role: "Sole iOS Developer",
            year: "2026",
            gitHubURL: URL(string: "https://github.com/aaravmehta/CampusHub-iOS"),
            highlights: [
                "Built reusable timetable cards with smooth spring animations",
                "Offline-first persistence for lecture notes and deadlines",
                "Adopted by 120+ classmates during beta testing"
            ]
        ),
        ProjectItem(
            title: "StudyPulse Focus Timer",
            description: "A distraction-free Pomodoro and study analytics app featuring customizable focus intervals, weekly streak charts, and motivational progress rings.",
            technologies: ["SwiftUI", "Combine", "Swift Charts", "WidgetKit"],
            imageName: "project_study_pulse",
            role: "UI Designer & Developer",
            year: "2025",
            gitHubURL: URL(string: "https://github.com/aaravmehta/StudyPulse"),
            highlights: [
                "Designed interactive circular progress timer and daily goal tracking",
                "Exportable weekly study summaries for exam prep"
            ]
        ),
        ProjectItem(
            title: "EcoRoute Campus Transit",
            description: "A smart campus shuttle and cycling route planner that highlights eco-friendly paths, live shuttle stops, and estimated walking times.",
            technologies: ["SwiftUI", "MapKit", "CoreLocation", "REST API"],
            imageName: "project_eco_route",
            role: "Mobile Team Lead",
            year: "2025",
            gitHubURL: URL(string: "https://github.com/aaravmehta/EcoRoute"),
            highlights: [
                "Integrated MapKit route overlays and custom stop annotations",
                "Won Best Campus Utility Award at Annual Tech Expo"
            ]
        ),
        ProjectItem(
            title: "SmartNotes Scanner",
            description: "A lightweight lecture whiteboard and notebook scanner that extracts clean text from photos and organizes study cards by subject.",
            technologies: ["SwiftUI", "VisionKit", "PDFKit", "CoreImage"],
            imageName: "project_smart_notes",
            role: "iOS Engineer",
            year: "2024",
            gitHubURL: nil,
            highlights: [
                "On-device text recognition for quick searchable lecture notes",
                "One-tap PDF export for easy sharing with study groups"
            ]
        )
    ]

    static let achievements: [AchievementItem] = [
        AchievementItem(
            title: "1st Place — Inter-College Mobile Hackathon",
            detail: "Built an accessibility-first campus navigation prototype in 24 hours with a 3-student team.",
            year: "2026",
            icon: "trophy.fill"
        ),
        AchievementItem(
            title: "Dean's Academic Honor List",
            detail: "Recognized for maintaining a 3.85+ GPA across four consecutive semesters.",
            year: "2025",
            icon: "star.circle.fill"
        ),
        AchievementItem(
            title: "Swift Student Workshop Mentor",
            detail: "Guided 40+ freshmen through building their first SwiftUI app during Orientation Week.",
            year: "2025",
            icon: "person.badge.shield.checkmark.fill"
        )
    ]

    static let certificates: [CertificateItem] = [
        CertificateItem(
            title: "iOS & SwiftUI Foundations",
            issuingOrganization: "Apple Developer Academy",
            issueDate: "March 2026",
            credentialID: "ADA-IOS-2026-418",
            imageName: "cert_ios_swift"
        ),
        CertificateItem(
            title: "Cloud & Mobile APIs",
            issuingOrganization: "Google Cloud Skills Boost",
            issueDate: "November 2025",
            credentialID: "GCSB-API-8821",
            imageName: "cert_cloud_dev"
        ),
        CertificateItem(
            title: "Campus Hackathon Winner",
            issuingOrganization: "ACM Student Chapter",
            issueDate: "January 2026",
            credentialID: "ACM-HACK-2026-01",
            imageName: "cert_hackathon"
        )
    ]
}
