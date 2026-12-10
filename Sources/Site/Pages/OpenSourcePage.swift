internal import Esperluette
internal import Foundation

@Page("/open-source")
struct OpenSourcePage {
    @Environment(\.localeIdentifier) private var locale
    @Environment(\.studioRepos) private var repos

    var metadata: PageMetadata {
        var ld: [String] = []
        if let catalogLD = ProjectCatalogExports.catalogJSONLD(repos: repos) {
            ld.append(catalogLD)
        }
        return PageMetadata(
            title: "\(L10n.string(.navOss, locale: locale)) · Aemi Studio",
            description: L10n.string(.metaOssDescription, locale: locale),
            openGraphImage: "https://aemi.studio/assets/og/open-source-\(locale.languageCode).png",
            jsonLD: ld
        )
    }

    @ViewBuilder
    var body: some View {
        let ranked = StudioGitHub.rankedRepos(from: repos)

        SiteShell {
            StudioHeader()
        } content: {
            h1 { Text(.navOss) }
            p { Text(.ossLede) }.class(StudioClasses.lede)

            div {
                serviceCard(
                    eyebrow: .ossGithubOrg,
                    badge: L10n.string(.ossRepoCount(Int64(ranked.count)), locale: locale),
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

            section {
                h2(id: "oss-repos") { Text(.navOss) }.class(StudioClasses.visuallyHidden)
                ul {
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
                            a(href: repo.githubURL) {
                                span(repo.name).class(StudioCatalogClasses.ossName.css)
                                span(summary).class(StudioCatalogClasses.ossDesc.css)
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
                                        span("").class(StudioCatalogClasses.ossDot.css).ariaHidden()
                                        lang
                                    }
                                    .class(StudioCatalogClasses.ossLang.css)
                                }
                            }
                            .class(StudioCatalogClasses.ossRow.css)
                        }
                    }
                }
                .class(StudioCatalogClasses.ossList.css, ThemeClasses.plainList)
            }
            .ariaLabelledBy("oss-repos")

            StudioFooter()
        }
    }

    private func serviceCard(
        eyebrow: LocalizedResource,
        badge: String,
        title: String,
        href: String,
        desc: LocalizedResource
    ) -> HTMLPhrasing {
        a(href: href) {
            span {
                span { Text(eyebrow) }
                span(badge).class(StudioCatalogClasses.ossBadge.css)
            }
            .class(StudioCatalogClasses.ossServiceTop.css)
            span {
                title
                symbol("arrow.up.right")
            }
            .class(StudioCatalogClasses.ossServiceTitle.css)
            span { Text(desc) }.class(StudioCatalogClasses.ossServiceDesc.css)
        }
        .class(StudioCatalogClasses.ossService.css)
    }
}
