internal import Esperluette

struct StudioHeader: ScopedView {
    let alternatePath: String

    func body(in scope: RenderScope) -> some View {
        let isFR = scope.effectiveLocaleIdentifier.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"
        let isPrivacy = scope.route.path == "/privacy" || scope.route.path == "/fr/privacy"

        return HTMLFlow {
            HTMLFlow.a(href: homePath, classes: .class(StudioClasses.wordmark), .aria(.label, "Aemi Studio")) {
                HTMLInteractiveSafe.span(classes: .class(StudioClasses.wmA)) { "aemi" }
                HTMLInteractiveSafe.span(classes: .class(StudioClasses.wmB)) { "studio" }
            }
            HTMLFlow.nav(.aria(.label, "Site")) {
                HTMLFlow.a(href: "\(homePath)#apps") { Text(.navApps) }
                HTMLFlow.a(href: "\(homePath)#lab") { Text(.navLab) }
                HTMLFlow.a(href: privacyPath) { Text(.navPrivacy) }
                    .ariaCurrent(isPrivacy ? .page : nil)
                HTMLFlow.a(href: alternatePath) { Text(.navLangOther) }
            }
        }
    }
}
