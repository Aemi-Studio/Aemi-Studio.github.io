internal import Esperluette
internal import EsperluetteTheme

struct StudioHomePage: Page {
    static let routePath = "/"
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        PageMetadata(
            title: "Aemi Studio",
            description: locale.languageCode == "fr"
                ? "Un side project sans but lucratif\u{202F}: de petites apps soignées pour iPhone, iPad et Mac."
                : "A non-profit side project making small, careful apps for iPhone, iPad and Mac.",
            openGraphImage: "https://aemi.studio/assets/images/home.opengraph.jpg"
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let altPath = isFR ? "/" : "/fr/"
        let privacyPath = isFR ? "/fr/privacy" : "/privacy"
        let apps = StudioCatalog.projects.filter { $0.section == .apps }
        let lab = StudioCatalog.projects.filter { $0.section == .lab }

        PageShell {
            StudioHeader(alternatePath: altPath)
        } content: {
            Heading(1, "Aemi Studio", classes: [StudioStyles.visuallyHidden])
            Element("p", classes: [StudioStyles.lede]) { LocalizedText(.studioAbout) }

            LedgerSection(id: "apps", title: "Apps") {
                Element("ul", attributes: [("role", "list")]) {
                    ForEach(apps) { AppRowView(project: $0) }
                }
                Element("p", classes: [StudioStyles.sectionNote]) { LocalizedText(.studioInProgress) }
            }

            LedgerSection(id: "lab", title: "Lab") {
                Element("ul", attributes: [("role", "list")]) {
                    ForEach(lab) { AppRowView(project: $0) }
                }
                Element("p", classes: [StudioStyles.sectionNote]) {
                    Text(isFR ? "Réalisés à l’" : "Made at the ")
                    Link("Apple Developer Academy", href: "https://developeracademy.unina.it")
                    Text(isFR ? " à Naples." : " in Naples.")
                }
            }

            LedgerSection(id: "team", title: isFR ? "Équipe" : "Team") {
                ContributorsGrid(credits: StudioCatalog.studioTeam)
            }

            LedgerSection(id: "privacy", title: isFR ? "Confidentialité" : "Privacy") {
                Paragraph {
                    LocalizedText(.studioPrivacyStatement)
                    Text(" ")
                    Link(href: privacyPath) { LocalizedText(.navPrivacyPolicy) }
                }
            }

            Element("div", classes: [StudioStyles.footnotes]) {
                Paragraph {
                    Element("sup") { Text("*") }
                    Text(" ")
                    LocalizedText(.studioSoonNote)
                }
            }

            StudioFooter()
        }
    }
}

struct StudioProjectPage: Page {
    static let routePath = "/app"
    let project: StudioProject
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        PageMetadata(
            title: "\(project.name) · Aemi Studio",
            description: project.subtitle.text(for: locale),
            openGraphImage: "https://aemi.studio/assets/images/\(project.slug).opengraph.jpg"
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let altPath = project.path(for: isFR ? .english : .french)

        PageShell {
            StudioHeader(alternatePath: altPath)
        } content: {
            Element("div", classes: [StudioStyles.appHead]) {
                Element("img", attributes: [("src", project.icon), ("alt", ""), ("width", "96"), ("height", "96")])
                Element("div") {
                    Element("div", classes: [StudioStyles.appTitleRow]) {
                        Heading(1, project.name)
                        if project.isSoon {
                            Element("span", classes: [StudioStyles.appBadge]) {
                                LocalizedText(.studioSoon)
                                Element("sup") { Text("*") }
                            }
                        }
                    }
                    Paragraph(project.subtitle.text(for: locale))
                    if let partner = project.partnerName, let url = project.partnerURL {
                        Element("p", classes: [StudioStyles.appPartner]) {
                            Text(isFR ? "En partenariat avec " : "In partnership with ")
                            Link(partner, href: url)
                            Text(".")
                        }
                    } else if project.isAcademyLab {
                        Element("p", classes: [StudioStyles.appPartner]) {
                            Text(isFR ? "Réalisé à l’" : "Made at the ")
                            Link("Apple Developer Academy", href: "https://developeracademy.unina.it")
                            Text(isFR ? " à Naples." : " in Naples.")
                        }
                    }
                }
            }

            Paragraph(project.body.text(for: locale))

            Element("div", classes: [StudioStyles.buttons]) {
                if let store = project.appStoreURL {
                    Link(href: store, classes: [ThemeTokens.button, ThemeTokens.buttonPrimary]) {
                        LocalizedText(.actionAppStore)
                    }
                }
                if let tf = project.testFlightURL {
                    let cls = project.appStoreURL == nil
                        ? [ThemeTokens.button, ThemeTokens.buttonPrimary]
                        : [ThemeTokens.button]
                    Link(href: tf, classes: cls) {
                        LocalizedText(.actionBeta)
                        Symbol("arrow.up.right")
                    }
                }
                if let gh = project.githubURL {
                    Link(href: gh, classes: [ThemeTokens.button]) {
                        LocalizedText(.actionSource)
                        Symbol("arrow.up.right")
                    }
                }
            }

            if !project.screenshots.isEmpty {
                Element("div", classes: [StudioStyles.shots]) {
                    ForEach(project.screenshots) { src in
                        Element("img", attributes: [("src", src), ("alt", ""), ("width", "144"), ("height", "312"), ("loading", "lazy")])
                    }
                }
            }

            if let partner = project.partnerName, let url = project.partnerURL {
                LedgerSection(id: "partner", title: isFR ? "Partenariat" : "Partnership") {
                    Paragraph {
                        Text(isFR ? "En partenariat avec " : "In partnership with ")
                        Link(partner, href: url)
                        Text(".")
                    }
                }
            }

            if !project.team.isEmpty {
                LedgerSection(id: "team", title: isFR ? "Équipe" : "Team") {
                    ContributorsGrid(credits: project.team)
                }
            }
            if !project.earlierContributors.isEmpty {
                LedgerSection(id: "earlier", title: isFR ? "Contributeurs initiaux" : "Earlier contributors") {
                    ContributorsGrid(credits: project.earlierContributors)
                }
            }
            if !project.contributors.isEmpty {
                LedgerSection(id: "contributors", title: isFR ? "Contributeurs" : "Contributors") {
                    ContributorsGrid(credits: project.contributors)
                }
            }

            if project.isSoon {
                Element("div", classes: [StudioStyles.footnotes]) {
                    Paragraph {
                        Element("sup") { Text("*") }
                        Text(" ")
                        LocalizedText(.studioSoonNote)
                    }
                }
            }

            StudioFooter()
        }
    }
}

struct StudioPrivacyPage: Page {
    static let routePath = "/privacy"
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        let isFR = locale.languageCode == "fr"
        return PageMetadata(
            title: isFR ? "Confidentialité · Aemi Studio" : "Privacy · Aemi Studio",
            description: isFR
                ? "Nos apps ne stockent, ne vendent ni ne partagent aucune donnée."
                : "Our apps don’t store, sell or share any of our users’ data.",
            openGraphImage: "https://aemi.studio/assets/images/privacy.opengraph.jpg"
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let altPath = isFR ? "/privacy" : "/fr/privacy"
        PageShell {
            StudioHeader(alternatePath: altPath)
        } content: {
            Heading(1) { LocalizedText(.navPrivacyPolicy) }
            Element("p", classes: [StudioStyles.privacyBig]) { LocalizedText(.studioPrivacyStatement) }
            Element("dl", classes: [StudioStyles.privacyDL]) {
                Element("dt") { LocalizedText(.privacyAppliesLabel) }
                Element("dd") { LocalizedText(.privacyAppliesValue) }
                Element("dt") { LocalizedText(.privacySiteLabel) }
                Element("dd") { LocalizedText(.privacySiteValue) }
                Element("dt") { LocalizedText(.privacyQuestionsLabel) }
                Element("dd") { Link("public@aemi.studio", href: "mailto:public@aemi.studio") }
            }
            StudioFooter()
        }
    }
}

struct StudioNotFoundPage: Page {
    static let routePath = "/404.html"

    var metadata: PageMetadata {
        PageMetadata(title: "404 · Aemi Studio", description: "Page not found.")
    }

    var body: some View {
        PageShell {
            StudioHeader(alternatePath: "/fr/")
        } content: {
            Heading(1, "404")
            Element("p", classes: [StudioStyles.lede]) {
                Text("This page could not be found.")
            }
            Element("p", classes: [StudioStyles.sectionNote]) {
                Link(href: "/") {
                    Text("Back to Aemi Studio")
                    Symbol("arrow.right")
                }
            }
            StudioFooter()
        }
    }
}
