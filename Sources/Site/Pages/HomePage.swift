internal import Esperluette

struct HomePage: Page {
    static let routePath = "/"
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        let isFR = locale.languageCode == "fr"
        let org = SchemaOrganization(
            name: "Aemi Studio",
            url: "https://aemi.studio",
            email: "mailto:public@aemi.studio",
            sameAs: ["https://github.com/Aemi-Studio"],
            founder: .person(name: "Guillaume Coquard", url: "https://gcqd.fr")
        )
        return PageMetadata(
            title: "Aemi Studio",
            description: isFR ? "Apps pour iPhone, iPad et Mac." : "Apps for iPhone, iPad and Mac.",
            openGraphImage: "https://aemi.studio/assets/og/home-\(isFR ? "fr" : "en").png",
            jsonLD: [JSONLDEncoder.encode(org)]
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"

        SiteShell {
            StudioHeader(alternatePath: isFR ? "/" : "/fr/")
        } content: {
            HTMLFlow.h1(classes: .class(StudioClasses.visuallyHidden)) { "Aemi Studio" }
            HTMLFlow.p(classes: .class(StudioClasses.lede)) { Text(.studioAbout) }

            shelfSection(id: "apps", title: "Apps", projects: StudioCatalog.apps) {
                HTMLFlow.p(classes: .class(StudioClasses.sectionNote)) { Text(.studioInProgress) }
            }

            shelfSection(id: "lab", title: "Lab", projects: StudioCatalog.lab) {
                StudioFooter.academyNote(isFR: isFR, plural: true, classes: .class(StudioClasses.sectionNote))
            }

            SiteLedgerSection(id: "team", title: isFR ? "Équipe" : "Team") {
                ContributorsGrid(credits: StudioCatalog.studioTeam)
            }

            SiteLedgerSection(id: "privacy", title: isFR ? "Confidentialité" : "Privacy") {
                HTMLFlow.p {
                    Text(.studioPrivacyStatement)
                    " "
                    HTMLPhrasing.a(href: privacyPath) { Text(.navPrivacyPolicy) }
                }
            }

            StudioFooter.soonFootnote
            StudioFooter()
        }
    }

    private func shelfSection(
        id: String,
        title: String,
        projects: [StudioProject],
        note: () -> HTMLFlow
    ) -> SiteLedgerSection {
        SiteLedgerSection(id: id, title: .verbatim(title)) {
            HTMLFlow.ul(.role(.list)) {
                HTMLListItems.forEach(projects) { project in appRow(project) }
            }
            note()
        }
    }

    private func appRow(_ project: StudioProject) -> HTMLListItems {
        HTMLListItems.li(classes: .class(StudioClasses.appRow)) {
            HTMLFlow.img(src: project.icon, alt: "", width: 52, height: 52)
            HTMLFlow.span {
                HTMLPhrasing.a(href: project.path(for: locale), classes: .class(StudioClasses.appTitle)) {
                    project.name
                }
                HTMLPhrasing.span(classes: .class(StudioClasses.appDesc)) { project.shelfLine.text(for: locale) }
            }
            if project.isSoon, let tf = project.testFlightURL {
                HTMLFlow.a(href: tf, classes: .class(StudioClasses.appStatus)) {
                    Text(.studioSoon)
                    HTMLInteractiveSafe.sup { "*" }
                }
            } else if let store = project.appStoreURL {
                HTMLFlow.a(href: store, classes: .class(StudioClasses.appStatus)) { "App Store" }
            }
        }
    }
}
