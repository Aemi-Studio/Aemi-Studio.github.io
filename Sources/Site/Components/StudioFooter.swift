internal import Esperluette

struct StudioFooter: ScopedView {
    func body(in scope: RenderScope) -> some View {
        let isFR = scope.effectiveLocaleIdentifier.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"

        return HTMLFlow.footer(classes: .class(StudioClasses.studioFooter)) {
            HTMLFlow.a(href: homePath) { Text(.navApps) }
            HTMLFlow.a(href: "\(homePath)#lab") { Text(.navLab) }
            HTMLFlow.a(href: privacyPath) { Text(.navPrivacy) }
            HTMLFlow.a(href: "https://github.com/Aemi-Studio") { Text(.navOss) }
            HTMLFlow.a(href: "mailto:public@aemi.studio") { "public@aemi.studio" }
            HTMLFlow.span { "© Aemi Studio" }
        }
    }

    static func academyNote(isFR: Bool, plural: Bool, classes: ClassList) -> HTMLFlow {
        let prefix =
            if isFR {
                plural ? "Réalisés à l’" : "Réalisé à l’"
            } else {
                "Made at the "
            }
        return HTMLFlow.p(classes: classes) {
            prefix
            HTMLPhrasing.a(href: "https://developeracademy.unina.it") { "Apple Developer Academy" }
            isFR ? " à Naples." : " in Naples."
        }
    }

    static var soonFootnote: HTMLFlow {
        HTMLFlow.div(classes: .class(StudioClasses.footnotes)) {
            HTMLFlow.p {
                HTMLPhrasing.sup { "*" }
                " "
                Text(.studioSoonNote)
            }
        }
    }
}
