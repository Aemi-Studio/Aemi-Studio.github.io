internal import Esperluette
internal import Foundation

extension EnvironmentValues {
    @Entry var studioRepos: [String: StudioGitHubRepo] = [:]
}

@main
struct AemiStudioSite: Site {
    var configuration: SiteConfiguration {
        SiteConfiguration(
            title: "Aemi Studio",
            summary: "Apps for iPhone, iPad and Mac.",
            host: "aemi.studio",
            locales: [.english, .french],
            styleSheet: StudioTheme.styleSheet
        ) {
            $0.additionalKnownPaths = [
                "/api/projects.json",
                "/\(ProjectCatalogExports.indexNowKey).txt"
            ]
            $0.additionalLLMsSections = ProjectCatalogExports.llmsSections(
                repos: StudioGitHub.loadSnapshot(root: FileManager.default.currentDirectoryPath)
            )
            $0.agentDiscovery = StudioAgentDiscovery.config
            $0.features.optimizeSVGs = true
        }
    }

    func configureEnvironment(_ environment: inout EnvironmentValues, in context: SiteBuildContext) throws {
        environment.studioRepos = try Self.loadRepos(in: context)
    }

    @SiteRouteBuilder
    func routes(in context: SiteBuildContext) throws -> [SitePageEntry] {
        HomePage()
        OpenSourcePage()
        PrivacyPage()
        for project in StudioCatalog.projects {
            let section = project.section == .apps ? "apps" : "lab"
            context.localizedEntries(basePath: project.routeBase, section: section) { _ in
                ProjectPage(project: project)
            }
        }
        NotFoundPage()
    }

    @SiteArtifactBuilder
    func artifacts(in context: SiteBuildContext) throws -> [SiteArtifact] {
        SiteArtifact.mergeDirectory(source: ".well-known", destination: ".well-known")
        SiteArtifact.custom { ctx in
            let repos = try Self.loadRepos(in: ctx)
            try ProjectCatalogExports.writeArtifacts(repos: repos, outputDirectory: ctx.outputDirectory)
        }
        SiteArtifact.openGraph(StudioOpenGraph.cards(in: context))
    }

    private static func loadRepos(in context: SiteBuildContext) throws -> [String: StudioGitHubRepo] {
        try context.cache.load([String: StudioGitHubRepo].self, key: "studio-repos") {
            StudioGitHub.loadSnapshot(root: context.rootDirectory)
        }
    }
}
