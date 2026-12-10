internal import Esperluette

@Page(error: .notFound)
struct NotFoundPage: Page {
    var metadata: PageMetadata {
        PageMetadata(title: "404 · Aemi Studio", description: "Page not found.")
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            h1("404")
            p("This page could not be found.").class(StudioClasses.lede)
            StudioFooter()
        }
    }
}
