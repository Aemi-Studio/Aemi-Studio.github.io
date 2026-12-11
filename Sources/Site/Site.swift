internal import Esperluette

@main
struct AemiStudioSite: Site {
    var configuration: SiteConfiguration {
        SiteConfiguration(
            title: "Aemi Studio",
            summary: "Small, native iOS, iPadOS, and macOS apps crafted with Swift and SwiftUI.",
            host: "aemi.studio",
            locales: [.english, .french],
            styleSheet: StudioTheme.styleSheet
        ) {
            $0.aliasGenerators.append(.stripPrefix("/lab"))
            $0.additionalKnownPaths = [
                "/api/projects.json",
                "/\(ProjectCatalogExports.indexNowKey).txt"
            ]
            $0.agentDiscovery = StudioAgentDiscovery.config
            $0.features.optimizeSVGs = true
        }
    }

    @SiteStoreBuilder
    var stores: [SiteStoreRegistration] {
        StudioReposStore.self
    }

    func configureBuild(_ configuration: inout SiteConfiguration, in context: SiteBuildContext) throws {
        configuration.additionalLLMsSections = ProjectCatalogExports.llmsSections(
            repos: context.store(StudioReposStore.self)
        )
    }

    @SiteRouteBuilder
    func routes(in _: SiteBuildContext) throws -> [SitePageEntry] {
        HomePage()
        OpenSourcePage()
        PrivacyPage()
        Pages(StudioCatalog.projects) { project in
            ProjectPage(project: project)
        }
        NotFoundPage()
    }

    @SiteArtifactBuilder
    func artifacts(in context: SiteBuildContext) throws -> [SiteArtifact] {
        let repos = context.store(StudioReposStore.self)
        SiteArtifact.mergeDirectory(source: ".well-known", destination: ".well-known")
        SiteArtifact.openGraph(StudioOpenGraph.cards(in: context))
        SiteArtifact.custom { ctx in
            try ProjectCatalogExports.writeArtifacts(repos: repos, outputDirectory: ctx.outputDirectory)
        }
    }
}
