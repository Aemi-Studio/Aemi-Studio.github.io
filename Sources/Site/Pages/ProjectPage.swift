internal import Esperluette

struct ProjectPage: Page {
    static let routePath = "/project"
    let project: StudioProject
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        let lang = locale.languageCode == "fr" ? "fr" : "en"
        let app = SchemaSoftwareApplication(
            name: project.name,
            description: project.subtitle.text(for: locale),
            url: "https://aemi.studio\(project.path(for: locale))",
            author: .organization(name: "Aemi Studio", url: "https://aemi.studio")
        )
        return PageMetadata(
            title: "\(project.name) · Aemi Studio",
            description: project.subtitle.text(for: locale),
            openGraphImage: "https://aemi.studio/assets/og/\(project.slug)-\(lang).png",
            jsonLD: [JSONLDEncoder.encode(app)]
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let altPath = project.path(for: isFR ? .english : .french)

        SiteShell {
            StudioHeader()
        } content: {
            HTMLFlow.div(classes: .class(StudioClasses.appHead)) {
                HTMLFlow.img(src: project.icon, alt: "", width: 96, height: 96, .fetchPriority(.high))
                appHeaderText()
            }

            HTMLFlow.p { project.body.text(for: locale) }

            HTMLFlow.div(classes: .class(StudioClasses.buttons)) {
                if let appStore = project.appStoreURL {
                    HTMLFlow.a(href: appStore, classes: [ThemeClasses.button, ThemeClasses.buttonPrimary]) {
                        Text(.actionAppStore)
                    }
                }
                if project.testFlightURL != nil {
                    // Beta enrollment is paused: still shown, but a native disabled button, not a link.
                    let cls: ClassList =
                        project.appStoreURL == nil
                        ? [ThemeClasses.button, ThemeClasses.buttonPrimary]
                        : [ThemeClasses.button]
                    HTMLFlow.button(classes: cls, .type("button"), .custom("disabled")) {
                        Text(.actionBeta)
                    }
                }
                if let gh = project.githubURL {
                    HTMLFlow.a(href: gh, classes: [ThemeClasses.button]) {
                        Text(.actionSource)
                        HTMLInteractiveSafe.symbol("arrow.up.right")
                    }
                }
            }

            if !project.media.isEmpty {
                HTMLFlow.div(classes: .class(StudioClasses.shots)) {
                    SiteScrollRail(label: .localized(.a11yScreenshots)) {
                        HTMLListItems.forEach(project.media) { item in
                            HTMLListItems.li {
                                switch item {
                                    case .image(let src, let w, let h):
                                        HTMLFlow.img(src: src, alt: "", width: w, height: h, .loading(.lazy))
                                    case .video(let webm, let mp4):
                                        HTMLFlow.video(
                                            .controls,
                                            .muted,
                                            .loop,
                                            .playsInline,
                                            .preload(.metadata),
                                            .aria(.label, .verbatim("\(project.name) preview"))
                                        ) {
                                            HTMLMediaChildren.source(src: webm, type: "video/webm")
                                            HTMLMediaChildren.source(src: mp4, type: "video/mp4")
                                        }
                                }
                            }
                        }
                    }
                }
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
            StudioFooter(alternatePath: altPath)
        }
    }

    private func appHeaderText() -> HTMLFlow {
        HTMLFlow.div {
            HTMLFlow.h1 { project.name }
            HTMLFlow.div(classes: .class(StudioClasses.appSubRow)) {
                HTMLFlow.p { project.subtitle.text(for: locale) }
                if project.isSoon {
                    HTMLFlow.span(classes: .class(StudioClasses.appBadge)) {
                        Text(.studioSoon)
                        HTMLPhrasing.sup { "*" }
                    }
                }
            }
            if let partner = project.partnerName, let url = project.partnerURL {
                HTMLFlow.p(classes: .class(StudioClasses.appPartner)) {
                    Text(.studioPartnerPrefix)
                    HTMLPhrasing.a(href: url) { partner }
                    "."
                }
            } else if project.isAcademyLab {
                StudioFooter.academyNote(plural: false, classes: .class(StudioClasses.appPartner))
            }
        }
    }
}
