internal import Esperluette
internal import EsperluetteTheme

struct StudioWordmark: View {
    let href: String

    var body: some View {
        Link(href: href, classes: [StudioStyles.wordmark]) {
            Element("span", classes: [StudioStyles.wordmarkA]) { Text("aemi") }
            Element("span", classes: [StudioStyles.wordmarkB]) { Text("studio") }
        }
    }
}

struct StudioHeader: ScopedView {
    let alternatePath: String

    func body(in scope: RenderScope) -> some View {
        let isFR = scope.route.locale.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"
        let isPrivacy = scope.route.path == "/privacy" || scope.route.path == "/fr/privacy"
        return TupleView(
            StudioWordmark(href: homePath),
            Element("nav") {
                Link(href: "\(homePath)#apps") { LocalizedText(.navApps) }
                Link(href: "\(homePath)#lab") { LocalizedText(.navLab) }
                if isPrivacy {
                    Element("a", attributes: [("href", privacyPath), ("aria-current", "page")]) {
                        LocalizedText(.navPrivacy)
                    }
                } else {
                    Link(href: privacyPath) { LocalizedText(.navPrivacy) }
                }
                Link(href: alternatePath) { LocalizedText(.navLangOther) }
            }.aria("label", "Site")
        )
    }
}

struct StudioFooter: ScopedView {
    func body(in scope: RenderScope) -> some View {
        let isFR = scope.route.locale.languageCode == "fr"
        let homePath = isFR ? "/fr/" : "/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"
        return Element("footer", classes: [StudioStyles.footer]) {
            Link(href: homePath) { LocalizedText(.navApps) }
            Link(href: "\(homePath)#lab") { LocalizedText(.navLab) }
            Link(href: privacyPath) { LocalizedText(.navPrivacy) }
            Link(href: "https://github.com/Aemi-Studio") { LocalizedText(.navOss) }
            Link("public@aemi.studio", href: "mailto:public@aemi.studio")
            Element("span") { Text("© Aemi Studio") }
        }
    }
}

struct AppRowView: ScopedView {
    let project: StudioProject

    func body(in scope: RenderScope) -> some View {
        let locale = scope.route.locale
        return Element("li", classes: [StudioStyles.appRow]) {
            Element("img", attributes: [("src", project.icon), ("alt", ""), ("width", "52"), ("height", "52")])
            Element("span") {
                Link(project.name, href: project.path(for: locale), classes: [StudioStyles.appTitle])
                Element("span", classes: [StudioStyles.appDesc]) { Text(project.shelfLine.text(for: locale)) }
            }
            if project.isSoon, let tf = project.testFlightURL {
                Link(href: tf, classes: [StudioStyles.appStatus]) {
                    LocalizedText(.studioSoon)
                    Element("sup") { Text("*") }
                }
            } else if let store = project.appStoreURL {
                Link("App Store", href: store, classes: [StudioStyles.appStatus])
            }
        }
    }
}

struct ContributorsGrid: ScopedView {
    let credits: [Credit]

    func body(in scope: RenderScope) -> some View {
        let locale = scope.route.locale
        return Element("div", classes: [StudioStyles.people]) {
            ForEach(credits) { credit in
                if let person = StudioCatalog.people[credit.personID] {
                    Link(href: person.url, classes: [StudioStyles.person]) {
                        Element("img", attributes: [("src", person.avatar), ("alt", ""), ("width", "40"), ("height", "40")])
                        Element("span") {
                            Element("strong") { Text(person.name) }
                            Element("span", classes: [StudioStyles.personRole]) { Text(credit.role.text(for: locale)) }
                        }
                    }
                }
            }
        }
    }
}
