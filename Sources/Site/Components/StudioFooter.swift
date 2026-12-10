internal import Esperluette
internal import Foundation

struct StudioFooter: ScopedView {
    let alternatePath: String

    private static var copyrightNotice: String {
        "© 2024–\(Calendar(identifier: .gregorian).component(.year, from: Date())) Aemi Studio"
    }

    func body(in scope: RenderScope) -> some View {
        let prefix = scope.effectiveLocaleIdentifier.languageCode == "fr" ? "/fr" : ""
        let home = "\(prefix)/"

        return footer {
            div {
                a(href: home) { Text(.navApps) }
                a(href: "\(home)#lab") { Text(.navLab) }
                a(href: "\(prefix)/open-source") { Text(.navOss) }
                a(href: "\(prefix)/privacy") { Text(.navPrivacy) }
                a(href: "mailto:public@aemi.studio") { "public@aemi.studio" }
            }
            .class(StudioClasses.footerLinks)
            div {
                span { Self.copyrightNotice }
                SiteLocaleSwitcher.englishFrench(
                    currentLocale: scope.effectiveLocaleIdentifier,
                    currentPath: scope.route.path,
                    alternatePath: alternatePath,
                    frenchFlag: .franceNavy
                )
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
