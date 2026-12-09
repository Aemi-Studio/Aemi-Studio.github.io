internal import Esperluette

@main
struct AemiStudioSite: Site {
    var configuration: SiteConfiguration {
        SiteConfiguration(
            identity: SiteIdentity(
                title: "Aemi Studio",
                summary: "Apps for iPhone, iPad and Mac.",
                host: "aemi.studio",
                baseURL: "https://aemi.studio"
            ),
            styleSheet: StudioTheme.styleSheet
        ) {
            $0.defaultLocale = .english
            $0.supportedLocales = [.english, .french]
            $0.hosting = .cloudflarePages
            $0.agentDiscovery = StudioAgentDiscovery.config
        }
    }

    func routes(in context: SiteBuildContext) throws -> [SitePageEntry] {
        context.localizedEntries(basePath: "/", section: "pages") { HomePage(locale: $0) }
        context.localizedEntries(basePath: "/privacy", section: "pages") { PrivacyPage(locale: $0) }
        for project in StudioCatalog.projects {
            let section = project.section == .apps ? "apps" : "lab"
            context.localizedEntries(basePath: project.routeBase, section: section) {
                ProjectPage(project: project, locale: $0)
            }
        }
        SitePageEntry(NotFoundPage(), route: context.route("/404.html"), section: "error")
    }

    func artifacts(in context: SiteBuildContext) throws -> [SiteArtifact] {
        SiteArtifact.mergeDirectory(source: "assets", destination: "assets")
        SiteArtifact.copyItem(source: "favicon.ico", destination: "favicon.ico")
        SiteArtifact.copyItem(source: "favicon.svg", destination: "favicon.svg")
        SiteArtifact.copyItem(source: "apple-touch-icon.png", destination: "apple-touch-icon.png")
        SiteArtifact.mergeDirectory(source: ".well-known", destination: ".well-known")
        SiteArtifact.openGraph(StudioOpenGraph.cards(in: context))
    }
}
