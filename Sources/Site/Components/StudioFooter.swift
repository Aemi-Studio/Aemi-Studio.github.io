internal import Esperluette

struct StudioFooter: ScopedView {
    func body(in scope: RenderScope) -> some View {
        let isFR = scope.effectiveLocaleIdentifier.languageCode == "fr"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"

        return HTMLFlow.footer(classes: .class(StudioClasses.studioFooter)) {
            HTMLFlow.a(href: privacyPath) { Text(.navPrivacy) }
            HTMLFlow.a(href: "https://github.com/Aemi-Studio") { "GitHub" }
            HTMLFlow.a(href: "mailto:public@aemi.studio") { "public@aemi.studio" }
            HTMLFlow.span { "Aemi Studio" }
        }
    }
}
