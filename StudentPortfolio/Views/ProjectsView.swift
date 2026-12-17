import SwiftUI

/// Projects tab displaying a responsive grid/list of student projects with drill-down details.
struct ProjectsView: View {
    @State private var searchText = ""

    private var filteredProjects: [ProjectItem] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return PortfolioData.projects }
        return PortfolioData.projects.filter { project in
            project.title.localizedCaseInsensitiveContains(query) ||
            project.description.localizedCaseInsensitiveContains(query) ||
            project.technologies.contains { $0.localizedCaseInsensitiveContains(query) }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if filteredProjects.isEmpty {
                        ContentUnavailableView(
                            "No Matching Projects",
                            systemImage: "magnifyingglass",
                            description: Text("Try searching by another project name or technology.")
                        )
                        .padding(.top, 48)
                    } else {
                        LazyVGrid(
                            columns: [GridItem(.adaptive(minimum: 300), spacing: 16)],
                            spacing: 16
                        ) {
                            ForEach(filteredProjects) { project in
                                NavigationLink(value: project) {
                                    ProjectCardView(project: project)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(.horizontal, AppTheme.horizontalPadding)
                .padding(.vertical, 16)
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("Projects")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $searchText, prompt: "Search projects or technologies")
            .navigationDestination(for: ProjectItem.self) { project in
                ProjectDetailView(project: project)
            }
        }
    }
}
