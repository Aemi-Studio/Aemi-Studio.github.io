internal import Esperluette
internal import Foundation

struct StudioFooter: View {
    private static var copyrightNotice: String {
        "© 2024–\(Calendar(identifier: .gregorian).component(.year, from: Date())) Aemi Studio"
    }

    var body: some View {
        footer {
            div {
                SiteLink(to: HomePage.self) { Text(.navApps) }
                SiteLink(to: HomePage.self, anchor: .lab) { Text(.navLab) }
                SiteLink(to: OpenSourcePage.self) { Text(.navOss) }
                SiteLink(to: PrivacyPage.self) { Text(.navPrivacy) }
                a("public@aemi.studio", href: "mailto:public@aemi.studio")
            }
            .class(StudioClasses.footerLinks)
            div {
                span(Self.copyrightNotice)
                SiteLocaleSwitcher.englishFrench(frenchFlag: .franceNavy)
            }
            .class(StudioClasses.footerMeta)
        }
        .class(StudioClasses.studioFooter)
    }

    static func academyNote(plural: Bool, classes: ClassList) -> HTMLFlow {
        p(classes: classes) {
            Text(plural ? .studioAcademyPrefixPlural : .studioAcademyPrefix)
            a("Apple Developer Academy", href: "https://developeracademy.unina.it")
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
