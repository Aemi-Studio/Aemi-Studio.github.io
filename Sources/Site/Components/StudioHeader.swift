internal import Esperluette

/// Top studio header: B3 chevron back link on subpages (`‹ Back` / `‹ Retour`), `aemistudio` wordmark on home,
/// and minimal 2-item nav (`Open Source · Privacy`) with Apps/Lab anchor links in `StudioFooter`.
struct StudioHeader: View {
    @Environment(\.route) private var route

    var body: some View {
        HTMLFlow {
            SiteBrandLink(
                mode: .chevronBack,
                classes: .class(StudioClasses.wordmark),
                ariaLabel: "Aemi Studio",
                backLabel: .localized(.navBack)
            ) {
                span("aemi").class(StudioClasses.wmA)
                span("studio").class(StudioClasses.wmB)
            }
            nav {
                a(href: route.href("/open-source")) { Text(.navOss) }
                    .ariaCurrent(route.isActive("/open-source") ? .page : nil)
                a(href: route.href("/privacy")) { Text(.navPrivacy) }
                    .ariaCurrent(route.isActive("/privacy") ? .page : nil)
            }
            .ariaLabel("Site")
        }
    }
}
