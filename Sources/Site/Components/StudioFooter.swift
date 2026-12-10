internal import Esperluette
internal import Foundation

struct StudioFooter: View {
    @Environment(\.route) private var route

    private static var copyrightNotice: String {
        "© 2024–\(Calendar(identifier: .gregorian).component(.year, from: Date())) Aemi Studio"
    }

    var body: some View {
        let home = route.href("/")
        footer {
            div {
                a(href: home) { Text(.navApps) }
                a(href: "\(home)#lab") { Text(.navLab) }
                a(href: route.href("/open-source")) { Text(.navOss) }
                a(href: route.href("/privacy")) { Text(.navPrivacy) }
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
