internal import Esperluette

struct StudioFooter: ScopedView {
    func body(in scope: RenderScope) -> some View {
        let isFR = scope.effectiveLocaleIdentifier.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"

        return footer {
            div {
                a(href: homePath) { Text(.navApps) }
                a(href: "\(homePath)#lab") { Text(.navLab) }
                a(href: privacyPath) { Text(.navPrivacy) }
                a(href: "https://github.com/Aemi-Studio") { Text(.navOss) }
            }
            .class(StudioClasses.footerLinks)
            div {
                a(href: "mailto:public@aemi.studio") { "public@aemi.studio" }
                span { "© Aemi Studio" }
            }
            .class(StudioClasses.footerMeta)
        }
        .class(StudioClasses.studioFooter)
    }

    static func academyNote(plural: Bool, classes: ClassList) -> HTMLFlow {
        p(classes: classes) {
            Text(plural ? .studioAcademyPrefixPlural : .studioAcademyPrefix)
            a(href: "https://developeracademy.unina.it") { "Apple Developer Academy" }
            Text(.studioAcademySuffix)
        }
    }

    static var soonFootnote: HTMLFlow {
        div {
            p {
                sup { "*" }
                " "
                Text(.studioSoonNote)
            }
        }
        .class(StudioClasses.footnotes)
    }
}
