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
        let labNote: HTMLTextValue =
            isFR
            ? "Prototypes réalisés à l’Apple Developer Academy." : "Prototypes built at the Apple Developer Academy."
        SiteShell {
            StudioHeader(alternatePath: isFR ? "/" : "/fr/")
        } content: {
            HTMLFlow.h1(classes: .class(StudioClasses.visuallyHidden)) { "Aemi Studio" }
            HTMLFlow.p(classes: .class(StudioClasses.lede)) { Text(.studioAbout) }
            shelfSection(
                id: "apps",
                title: .localized(.navApps),
                projects: StudioCatalog.apps,
                note: .localized(.studioInProgress)
            )
            shelfSection(id: "lab", title: .localized(.navLab), projects: StudioCatalog.lab, note: labNote)
            HTMLFlow.p(classes: .class(StudioClasses.footnotes)) { Text(.studioSoonNote) }
            StudioFooter()
        }
    }

    private func shelfSection(
        id: String,
        title: HTMLTextValue,
        projects: [StudioProject],
        note: HTMLTextValue
    ) -> SiteLedgerSection {
        SiteLedgerSection(id: id, title: title) {
            HTMLFlow.ul(.role(.list)) {
                HTMLListItems.forEach(projects) { project in appRow(project) }
            }
            HTMLFlow.p(classes: .class(StudioClasses.sectionNote)) { HTMLPhrasing([.text(note)]) }
        }
    }

    private func appRow(_ project: StudioProject) -> HTMLListItems {
        let isFR = locale.languageCode == "fr"
        return HTMLListItems.li(classes: .class(StudioClasses.appRow)) {
            HTMLFlow.img(src: project.icon, alt: "", width: 52, height: 52, .loading(.lazy))
            HTMLFlow.div {
                HTMLFlow.a(href: project.path(for: locale), classes: .class(StudioClasses.appTitle)) { project.name }
                HTMLFlow.span(classes: .class(StudioClasses.appDesc)) { project.shelfLine.text(for: locale) }
            }
            shelfStatus(for: project, isFR: isFR)
        }
    }

    private func shelfStatus(for project: StudioProject, isFR: Bool) -> HTMLFlow {
        if let appStore = project.appStoreURL {
            return HTMLFlow.a(href: appStore, classes: .class(StudioClasses.appStatus)) {
                "App Store"
                HTMLInteractiveSafe.symbol("arrow.up.right")
            }
        }
        if project.isSoon, let tf = project.testFlightURL {
            return HTMLFlow.a(href: tf, classes: .class(StudioClasses.appStatus)) { Text(.studioSoon) }
        }
        return HTMLFlow.span(classes: .class(StudioClasses.appStatus)) { isFR ? "Archivé" : "Archived" }
    }
}
