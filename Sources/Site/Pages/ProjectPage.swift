internal import Esperluette

struct ProjectPage: DynamicPage {
    @Environment(\.localeIdentifier) private var locale
    @Environment(\.route) private var routeContext
    let project: StudioProject

    var route: StudioProject { project }
    var instanceAliases: [RouteAlias] { project.aliases }

    var metadata: PageMetadata {
        let app = SchemaSoftwareApplication(
            name: project.name,
            description: project.subtitle.text(for: locale),
            url: routeContext.canonicalURL,
            author: .organization(name: "Aemi Studio", url: routeContext.siteBaseURL)
        )
        return PageMetadata(
            title: "\(project.name) · Aemi Studio",
            description: project.subtitle.text(for: locale),
            openGraphImage: StudioURLs.openGraphImage(project.slug, locale: locale),
            jsonLD: [JSONLDEncoder.encode(app)]
        )
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            div {
                img(src: project.icon, alt: "", width: 96, height: 96, .fetchPriority(.high))
                appHeaderText()
            }
            .class(StudioClasses.appHead)

            p(project.body.text(for: locale))

            div {
                if let appStore = project.appStoreURL {
                    a(href: appStore) { Text(.actionAppStore) }
                        .class(ThemeClasses.button, ThemeClasses.buttonPrimary)
                }
                if project.testFlightURL != nil {
                    button(.type("button"), .custom("disabled")) { Text(.actionBeta) }
                        .class(ThemeClasses.button)
                        .class(when: project.appStoreURL == nil, ThemeClasses.buttonPrimary)
                }
                if let gh = project.githubURL {
                    a(href: gh) {
                        Text(.actionSource)
                        symbol("arrow.up.right")
                    }
                    .class(ThemeClasses.button)
                }
            }
            .class(StudioClasses.buttons)

            if !project.media.isEmpty {
                div {
                    SiteScrollRail(label: .localized(.a11yScreenshots)) {
                        for item in project.media {
                            li {
                                switch item {
                                    case .image(let src, let w, let h):
                                        img(src: src, alt: "", width: w, height: h).lazy()
                                    case .video(let webm, let mp4):
                                        video(
                                            .controls,
                                            .muted,
                                            .loop,
                                            .playsInline,
                                            .preload(.metadata)
                                        ) {
                                            source(src: webm, type: "video/webm")
                                            source(src: mp4, type: "video/mp4")
                                        }
                                        .ariaLabel("\(project.name) preview")
                                }
                            }
                        }
                    }
                }
                .class(StudioClasses.shots)
            }

            if !project.team.isEmpty {
                SiteLedgerSection(id: "team", title: .localized(.secTeam)) {
                    ContributorsGrid(credits: project.team)
                }
            }
            if !project.earlierContributors.isEmpty {
                SiteLedgerSection(id: "earlier", title: .localized(.secEarlier)) {
                    ContributorsGrid(credits: project.earlierContributors)
                }
            }
            if !project.contributors.isEmpty {
                SiteLedgerSection(id: "contributors", title: .localized(.secContributors)) {
                    ContributorsGrid(credits: project.contributors)
                }
            }
            if project.isSoon { StudioFooter.soonFootnote }
            StudioFooter()
        }
    }

    private func appHeaderText() -> HTMLFlow {
        div {
            h1(project.name)
            div {
                p(project.subtitle.text(for: locale))
                if project.isSoon {
                    span {
                        Text(.studioSoon)
                        sup { "*" }
                    }
                    .class(StudioClasses.appBadge)
                }
            }
            .class(StudioClasses.appSubRow)
            if let partner = project.partnerName, let url = project.partnerURL {
                p {
                    Text(.studioPartnerPrefix)
                    a(partner, href: url)
                    "."
                }
                .class(StudioClasses.appPartner)
            } else if project.isAcademyLab {
                StudioFooter.academyNote(plural: false, classes: .class(StudioClasses.appPartner))
            }
        }
    }
}
