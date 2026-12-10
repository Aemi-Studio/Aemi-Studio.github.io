internal import Esperluette
internal import Foundation

struct OpenSourcePage: Page {
    static let routePath = "/open-source"
    let locale: LocaleIdentifier
    let repos: [String: StudioGitHubRepo]

    var metadata: PageMetadata {
        let lang = locale.languageCode
        var ld: [String] = []
        if let catalogLD = ProjectCatalogExports.catalogJSONLD(repos: repos) {
            ld.append(catalogLD)
        }
        return PageMetadata(
            title: "\(L10n.string(.navOss, locale: locale)) · Aemi Studio",
            description: L10n.string(.metaOssDescription, locale: locale),
            openGraphImage: "https://aemi.studio/assets/og/open-source-\(lang).png",
            jsonLD: ld
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        let ranked = StudioGitHub.rankedRepos(from: repos)

        SiteShell {
            StudioHeader()
        } content: {
            h1 { Text(.navOss) }
            p { Text(.ossLede) }.class(StudioClasses.lede)

            div {
                let repoCount = ranked.count.formatted(.number.locale(locale.foundationLocale))
                serviceCard(
                    eyebrow: .ossGithubOrg,
                    badge: isFR ? "\(repoCount) dépôts" : "\(repoCount) repos",
                    title: "github.com/Aemi-Studio",
                    href: "https://github.com/Aemi-Studio",
                    desc: .ossGithubDesc
                )
                serviceCard(
                    eyebrow: .ossLiveService,
                    badge: "MCP · API",
                    title: "apple-docs.everest.mt",
                    href: "https://apple-docs.everest.mt",
                    desc: .ossAppleDocsDesc
                )
            }
            .class(StudioCatalogClasses.ossServices.css)

            section(.aria(.labelledby, "oss-repos")) {
                h2(id: "oss-repos") { Text(.navOss) }.class(StudioClasses.visuallyHidden)
                ul(classes: .class(StudioCatalogClasses.ossList.css), .role(.list)) {
                    for entry in ranked {
                        let repo = entry.repo
                        let catalogMatch = StudioCatalog.projects.first {
                            $0.slug.caseInsensitiveCompare(repo.name) == .orderedSame
                                || $0.name.caseInsensitiveCompare(repo.name) == .orderedSame
                        }
                        let summary: String =
                            if !repo.description.isEmpty {
                                repo.description
                            } else if let matched = catalogMatch {
                                matched.shelfLine.text(for: locale)
                            } else {
                                L10n.string(.ossFallbackDesc, locale: locale)
                            }
                        li {
                            a(href: repo.githubURL, classes: .class(StudioCatalogClasses.ossRow.css)) {
                                span { repo.name }.class(StudioCatalogClasses.ossName.css)
                                span { summary }.class(StudioCatalogClasses.ossDesc.css)
                                span {
                                    if let stars = repo.stars, stars > 0 {
                                        symbol("star.fill")
                                        " "
                                        Text(stars, format: .number)
                                    }
                                }
                                .class(StudioCatalogClasses.ossStars.css)
                                if let lang = repo.primaryLanguage {
                                    span {
                                        span {}.class(StudioCatalogClasses.ossDot.css).ariaHidden()
                                        lang
                                    }
                                    .class(StudioCatalogClasses.ossLang.css)
                                }
                            }
                        }
                    }
                }
            }
            StudioFooter(alternatePath: isFR ? "/open-source" : "/fr/open-source")
        }
    }

    private func serviceCard(
        eyebrow: LocalizedResource,
        badge: String,
        title: String,
        href: String,
        desc: LocalizedResource
    ) -> HTMLPhrasing {
        a(href: href, classes: .class(StudioCatalogClasses.ossService.css)) {
            span {
                span { Text(eyebrow) }
                span { badge }.class(StudioCatalogClasses.ossBadge.css)
            }
            .class(StudioCatalogClasses.ossServiceTop.css)
            span {
                title
                symbol("arrow.up.right")
            }
            .class(StudioCatalogClasses.ossServiceTitle.css)
            span { Text(desc) }.class(StudioCatalogClasses.ossServiceDesc.css)
        }
    }
}
