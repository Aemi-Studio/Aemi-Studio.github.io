internal import Esperluette

struct HomePage: Page {
    static let routePath = "/"
    let locale: LocaleIdentifier
    let repos: [String: StudioGitHubRepo]

    var metadata: PageMetadata {
        let org = SchemaOrganization(
            name: "Aemi Studio",
            url: "https://aemi.studio",
            email: "mailto:public@aemi.studio",
            sameAs: ["https://github.com/Aemi-Studio", "https://gcqd.fr", "https://apple-docs.everest.mt"],
            founder: .person(name: "Guillaume Coquard", url: "https://gcqd.fr")
        )
        var ld = [JSONLDEncoder.encode(org)]
        if let catalogLD = ProjectCatalogExports.catalogJSONLD(repos: repos) {
            ld.append(catalogLD)
        }
        return PageMetadata(
            title: "Aemi Studio",
            description: L10n.string(.metaHomeDescription, locale: locale),
            openGraphImage: "https://aemi.studio/assets/og/home-\(locale.languageCode).png",
            jsonLD: ld
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"

        SiteShell {
            StudioHeader()
        } content: {
            HTMLFlow.h1(classes: .class(StudioClasses.visuallyHidden)) { "Aemi Studio" }
            HTMLFlow.p(classes: .class(StudioClasses.lede)) { Text(.studioAbout) }

            shelfSection(id: "apps", title: .localized(.navApps), projects: StudioCatalog.apps) {
                HTMLFlow.p(classes: .class(StudioClasses.sectionNote)) { Text(.studioInProgress) }
            }

            shelfSection(id: "lab", title: .localized(.navLab), projects: StudioCatalog.lab) {
                StudioFooter.academyNote(plural: true, classes: .class(StudioClasses.sectionNote))
            }

            SiteLedgerSection(id: "team", title: .localized(.secTeam)) {
                ContributorsGrid(credits: StudioCatalog.studioTeam)
            }

            SiteLedgerSection(id: "privacy", title: .localized(.navPrivacy)) {
                HTMLFlow.p {
                    Text(.studioPrivacyStatement)
                    " "
                    HTMLPhrasing.a(href: privacyPath) { Text(.navPrivacyPolicy) }
                }
            }

            StudioFooter.soonFootnote
            StudioFooter(alternatePath: isFR ? "/" : "/fr/")
        }
    }

    private func shelfSection(
        id: String,
        title: HTMLTextValue,
        projects: [StudioProject],
        note: () -> HTMLFlow
    ) -> SiteLedgerSection {
        SiteLedgerSection(id: id, title: title) {
            HTMLFlow.ul(classes: .class(ThemeClasses.plainList)) {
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
            if project.isSoon {
                HTMLFlow.span(classes: .class(StudioClasses.appStatus)) {
                    Text(.studioSoon)
                    HTMLInteractiveSafe.sup { "*" }
                }
            } else if let store = project.appStoreURL {
                HTMLFlow.a(
                    href: store,
                    classes: .class(StudioClasses.appStatus),
                    .aria(.label, .verbatim("App Store — \(project.name)"))
                ) { "App Store" }
            }
        }
    }
}
