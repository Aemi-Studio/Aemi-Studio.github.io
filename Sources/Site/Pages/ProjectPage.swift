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
            StudioHeader(alternatePath: altPath)
        } content: {
            HTMLFlow.div(classes: .class(StudioClasses.appHead)) {
                HTMLFlow.img(src: project.icon, alt: "", width: 96, height: 96, .fetchPriority(.high))
                appHeaderText(isFR: isFR)
            }

            HTMLFlow.p { project.body.text(for: locale) }

            HTMLFlow.div(classes: .class(StudioClasses.buttons)) {
                if let appStore = project.appStoreURL {
                    HTMLFlow.a(href: appStore, classes: [ThemeClasses.button, ThemeClasses.buttonPrimary]) {
                        Text(.actionAppStore)
                    }
                }
                if let tf = project.testFlightURL {
                    let cls: ClassList =
                        project.appStoreURL == nil
                        ? [ThemeClasses.button, ThemeClasses.buttonPrimary]
                        : [ThemeClasses.button]
                    HTMLFlow.a(href: tf, classes: cls) {
                        Text(.actionBeta)
                        HTMLInteractiveSafe.symbol("arrow.up.right")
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
                    SiteScrollRail(label: isFR ? "Captures d’écran" : "Screenshots") {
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
                SiteLedgerSection(id: "team", title: isFR ? "Équipe" : "Team") {
                    ContributorsGrid(credits: project.team)
                }
            }
            if !project.earlierContributors.isEmpty {
                SiteLedgerSection(id: "earlier", title: isFR ? "Contributeurs initiaux" : "Earlier contributors") {
                    ContributorsGrid(credits: project.earlierContributors)
                }
            }
            if !project.contributors.isEmpty {
                SiteLedgerSection(id: "contributors", title: isFR ? "Contributeurs" : "Contributors") {
                    ContributorsGrid(credits: project.contributors)
                }
            }
            if project.isSoon { StudioFooter.soonFootnote }
            StudioFooter()
        }
    }

    private func appHeaderText(isFR: Bool) -> HTMLFlow {
        HTMLFlow.div {
            HTMLFlow.div(classes: .class(StudioClasses.appTitleRow)) {
                HTMLFlow.h1 { project.name }
                if project.isSoon {
                    HTMLFlow.span(classes: .class(StudioClasses.appBadge)) {
                        Text(.studioSoon)
                        HTMLPhrasing.sup { "*" }
                    }
                }
            }
            HTMLFlow.p { project.subtitle.text(for: locale) }
            if let partner = project.partnerName, let url = project.partnerURL {
                HTMLFlow.p(classes: .class(StudioClasses.appPartner)) {
                    isFR ? "En partenariat avec " : "In partnership with "
                    HTMLPhrasing.a(href: url) { partner }
                    "."
                }
            } else if project.isAcademyLab {
                StudioFooter.academyNote(isFR: isFR, plural: false, classes: .class(StudioClasses.appPartner))
            }
        }
    }
}
