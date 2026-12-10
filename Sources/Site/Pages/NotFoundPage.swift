internal import Esperluette

@Page("/404.html", localized: false, section: "error")
struct NotFoundPage {
    var metadata: PageMetadata {
        PageMetadata(title: "404 · Aemi Studio", description: "Page not found.")
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            h1("404")
            p("This page could not be found.").class(StudioClasses.lede)
            p {
                a(href: "/") {
                    "Back to Aemi Studio"
                    symbol("arrow.right")
                }
            }
            .class(StudioClasses.sectionNote)
            StudioFooter()
        }
    }
}
