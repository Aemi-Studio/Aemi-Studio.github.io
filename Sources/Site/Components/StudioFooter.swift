internal import Esperluette

struct StudioFooter: ScopedView {
    func body(in scope: RenderScope) -> some View {
        let isFR = scope.effectiveLocaleIdentifier.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"

        return HTMLFlow.footer(classes: .class(StudioClasses.studioFooter)) {
            HTMLFlow.div(classes: .class(StudioClasses.footerLinks)) {
                HTMLFlow.a(href: homePath) { Text(.navApps) }
                HTMLFlow.a(href: "\(homePath)#lab") { Text(.navLab) }
                HTMLFlow.a(href: privacyPath) { Text(.navPrivacy) }
                HTMLFlow.a(href: "https://github.com/Aemi-Studio") { Text(.navOss) }
            }
            HTMLFlow.div(classes: .class(StudioClasses.footerMeta)) {
                HTMLFlow.a(href: "mailto:public@aemi.studio") { "public@aemi.studio" }
                HTMLFlow.span { "© Aemi Studio" }
            }
        }
    }

    static func academyNote(plural: Bool, classes: ClassList) -> HTMLFlow {
        HTMLFlow.p(classes: classes) {
            Text(plural ? .studioAcademyPrefixPlural : .studioAcademyPrefix)
            HTMLPhrasing.a(href: "https://developeracademy.unina.it") { "Apple Developer Academy" }
            Text(.studioAcademySuffix)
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
