internal import Esperluette

/// Top studio header: B3 chevron back link on subpages (`‹ Back` / `‹ Retour`), `aemistudio` wordmark on home,
/// and clean nav without language clutter (moved to Footer L7 in `StudioFooter`).
struct StudioHeader: ScopedView {
    func body(in scope: RenderScope) -> some View {
        let isFR = scope.effectiveLocaleIdentifier.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let ossPath = isFR ? "/fr/open-source" : "/open-source"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"
        let isOSS = scope.route.path == "/open-source" || scope.route.path == "/fr/open-source"
        let isPrivacy = scope.route.path == "/privacy" || scope.route.path == "/fr/privacy"

        return HTMLFlow {
            SiteBrandLink(
                homePath: homePath,
                mode: .chevronBack,
                classes: .class(StudioClasses.wordmark),
                ariaLabel: "Aemi Studio"
            ) {
                span { "aemi" }.class(StudioClasses.wmA)
                span { "studio" }.class(StudioClasses.wmB)
            }
            nav(.aria(.label, "Site")) {
                a(href: "\(homePath)#apps") { Text(.navApps) }
                a(href: "\(homePath)#lab") { Text(.navLab) }
                a(href: ossPath) { Text(.navOss) }.ariaCurrent(isOSS ? .page : nil)
                a(href: privacyPath) { Text(.navPrivacy) }.ariaCurrent(isPrivacy ? .page : nil)
            }
        }
    }
}
