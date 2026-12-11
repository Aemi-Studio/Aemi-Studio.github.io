internal import Esperluette

@Page(error: .notFound)
struct NotFoundPage: Page {
    private static let routes: [NotFoundRouteItem] =
        [
            .page(HomePage.self),
            .page(OpenSourcePage.self),
            .page(PrivacyPage.self)
        ] + StudioCatalog.projects.map { .route($0, name: $0.slug) }

    var metadata: PageMetadata {
        PageMetadata(
            title: "404 · Aemi Studio",
            description: "Page not found.",
            scripts: [NotFoundPlayground.script(host: "aemi.studio", routes: Self.routes)]
        )
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            h1("404")
            p("This page could not be found.").class(StudioClasses.lede)
            NotFoundPlayground(host: "aemi.studio", routes: Self.routes)
            StudioFooter()
        }
    }
}
