internal import Esperluette

/// Top studio header: B3 chevron back link on subpages (`‹ Back` / `‹ Retour`), `aemistudio` wordmark on home,
/// and minimal 2-item nav (`Open Source · Privacy`) with Apps/Lab anchor links in `StudioFooter`.
struct StudioHeader: View {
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
                SiteNavLink(to: OpenSourcePage.self) { Text(.navOss) }
                SiteNavLink(to: PrivacyPage.self) { Text(.navPrivacy) }
            }
            .ariaLabel(.localized(.a11ySiteNavigation))
        }
    }
}
