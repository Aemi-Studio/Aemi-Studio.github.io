internal import Esperluette

@Page("/")
struct HomePage: Page {
    enum Anchor: String, PageAnchor {
        case apps
        case lab
        case team
        case privacy
    }

    @Environment(\.localeIdentifier) private var locale
    @Store(StudioReposStore.self) private var repos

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

            shelfSection(anchor: .apps, title: .localized(.navApps), projects: StudioCatalog.apps) {
                p { Text(.studioInProgress) }.class(StudioClasses.sectionNote)
            }

            shelfSection(anchor: .lab, title: .localized(.navLab), projects: StudioCatalog.lab) {
                StudioFooter.academyNote(plural: true, classes: .class(StudioClasses.sectionNote))
            }

            SiteLedgerSection(anchor: Anchor.team, title: .localized(.secTeam)) {
                ContributorsGrid(credits: StudioCatalog.studioTeam)
            }

            SiteLedgerSection(anchor: Anchor.privacy, title: .localized(.navPrivacy)) {
                p {
                    Text(.studioPrivacyStatement)
                    " "
                    SiteLink(to: PrivacyPage.self) { Text(.navPrivacyPolicy) }
                }
            }

            StudioFooter.soonFootnote
            StudioFooter()
        }
    }

    private func shelfSection(
        anchor: Anchor,
        title: HTMLTextValue,
        projects: [StudioProject],
        note: () -> HTMLFlow
    ) -> SiteLedgerSection {
        SiteLedgerSection(anchor: anchor, title: title) {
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
                SiteLink(to: project, classes: .class(StudioClasses.appTitle)) { project.name }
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
