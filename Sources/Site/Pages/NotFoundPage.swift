internal import Esperluette

struct NotFoundPage: Page {
    static let routePath = "/404.html"

    var metadata: PageMetadata {
        PageMetadata(title: "404 · Aemi Studio", description: "Page not found.")
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            HTMLFlow.h1 { "404" }
            HTMLFlow.p(classes: .class(StudioClasses.lede)) { "This page could not be found." }
            HTMLFlow.p(classes: .class(StudioClasses.sectionNote)) {
                HTMLPhrasing.a(href: "/") {
                    "Back to Aemi Studio"
                    HTMLInteractiveSafe.symbol("arrow.right")
                }
            }
            StudioFooter(alternatePath: "/fr/")
        }
    }
}
