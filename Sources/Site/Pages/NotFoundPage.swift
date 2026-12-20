internal import Esperluette

@Page(error: .notFound)
struct NotFoundPage: Page {
    @Environment(\.route) private var route

    private static let routes: [NotFoundRouteItem] =
        [
            .page(HomePage.self),
            .page(OpenSourcePage.self),
            .page(PrivacyPage.self)
        ] + StudioCatalog.projects.map { .route($0, name: $0.slug) }

    var metadata: PageMetadata {
        PageMetadata(
            title: .metaNotFoundTitle,
            description: .metaNotFoundDescription,
            scripts: [NotFoundPlayground.script(host: route.siteHost, routes: Self.routes, urlStyle: route.urlStyle)]
        )
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            h1("404")
            p { Text(.notFoundLede) }.class(StudioClasses.lede)
            NotFoundPlayground(host: route.siteHost, routes: Self.routes)
            StudioFooter()
        }
    }
}
