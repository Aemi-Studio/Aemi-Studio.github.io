internal import Esperluette

@Page("/")
struct HomePage {
    @Environment(\.localeIdentifier) private var locale
    @Environment(\.route) private var route
    @Environment(\.studioRepos) private var repos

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
        SiteShell {
            StudioHeader()
        } content: {
            h1("Aemi Studio").class(StudioClasses.visuallyHidden)
            p { Text(.studioAbout) }.class(StudioClasses.lede)

            shelfSection(id: "apps", title: .localized(.navApps), projects: StudioCatalog.apps) {
                p { Text(.studioInProgress) }.class(StudioClasses.sectionNote)
            }

            shelfSection(id: "lab", title: .localized(.navLab), projects: StudioCatalog.lab) {
                StudioFooter.academyNote(plural: true, classes: .class(StudioClasses.sectionNote))
            }

            SiteLedgerSection(id: "team", title: .localized(.secTeam)) {
                ContributorsGrid(credits: StudioCatalog.studioTeam)
            }

            SiteLedgerSection(id: "privacy", title: .localized(.navPrivacy)) {
                p {
                    Text(.studioPrivacyStatement)
                    " "
                    a(href: route.href("/privacy")) { Text(.navPrivacyPolicy) }
                }
            }

            StudioFooter.soonFootnote
            StudioFooter()
        }
    }

    private func shelfSection(
        id: String,
        title: HTMLTextValue,
        projects: [StudioProject],
        note: () -> HTMLFlow
    ) -> SiteLedgerSection {
        SiteLedgerSection(id: id, title: title) {
            ul {
                for project in projects { appRow(project) }
            }
            .class(ThemeClasses.plainList)
            note()
        }
    }

    private func appRow(_ project: StudioProject) -> HTMLListItems {
        li {
            img(src: project.icon, alt: "", width: 52, height: 52)
            span {
                a(project.name, href: project.path(for: locale)).class(StudioClasses.appTitle)
                span(project.shelfLine.text(for: locale)).class(StudioClasses.appDesc)
            }
            if project.isSoon {
                span {
                    Text(.studioSoon)
                    sup { "*" }
                }
                .class(StudioClasses.appStatus)
            } else if let store = project.appStoreURL {
                a("App Store", href: store)
                    .class(StudioClasses.appStatus)
                    .ariaLabel("App Store — \(project.name)")
            }
        }
        .class(StudioClasses.appRow)
    }
}
