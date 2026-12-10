internal import Esperluette
internal import Foundation

/// Machine-readable project indexing artifacts for `aemi.studio`:
/// - `/api/projects.json`: ranked catalog of all public `Aemi-Studio` GitHub repositories
/// - Schema.org `@graph` JSON-LD (`ItemList` of `SoftwareSourceCode`)
/// - `llms.txt` Open-Source & Ecosystem sections (linking `Aemi-Studio` repos + `apple-docs.everest.mt`)
/// - Static IndexNow verification key file (`/<indexNowKey>.txt`)
enum ProjectCatalogExports {
    /// Deterministic static IndexNow verification key for `aemi.studio` (public by IndexNow spec).
    static let indexNowKey = "c4b1e8a3f9d24751a6c0d3e8b5f29417"

    private struct CatalogDocument: Encodable {
        let generatedAt: String
        let organization: String
        let profileURL: String
        let repositories: [RepoEntry]

        enum CodingKeys: String, CodingKey {
            case generatedAt = "generated_at"
            case organization
            case profileURL = "profile_url"
            case repositories
        }
    }

    private struct RepoEntry: Encodable {
        let rank: Int
        let name: String
        let fullName: String
        let description: String
        let repositoryURL: String
        let homepage: String?
        let primaryLanguage: String?
        let languages: [String]
        let stars: Int
        let release: String?
        let pushedAt: String
        let topics: [String]
        let license: String?

        enum CodingKeys: String, CodingKey {
            case rank, name, description, homepage, languages, stars, release, topics, license
            case fullName = "full_name"
            case repositoryURL = "repository_url"
            case primaryLanguage = "primary_language"
            case pushedAt = "pushed_at"
        }
    }

    static func writeArtifacts(repos: [String: StudioGitHubRepo], outputDirectory: String) throws {
        let ranked = StudioGitHub.rankedRepos(from: repos)
        let doc = CatalogDocument(
            generatedAt: ISO8601DateFormatter().string(from: Date()),
            organization: "Aemi Studio",
            profileURL: "https://github.com/Aemi-Studio",
            repositories: ranked.enumerated()
                .map { idx, entry in
                    RepoEntry(
                        rank: idx + 1,
                        name: entry.repo.name,
                        fullName: entry.key,
                        description: entry.repo.description,
                        repositoryURL: entry.repo.githubURL,
                        homepage: entry.repo.homepage,
                        primaryLanguage: entry.repo.primaryLanguage,
                        languages: entry.repo.languages.sorted { $0.value > $1.value }.map(\.key),
                        stars: entry.repo.stars ?? 0,
                        release: entry.repo.release,
                        pushedAt: entry.repo.pushed,
                        topics: entry.repo.topics ?? [],
                        license: entry.repo.license
                    )
                }
        )

        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        let apiDir = URL(fileURLWithPath: outputDirectory).appendingPathComponent("api")
        try FileManager.default.createDirectory(at: apiDir, withIntermediateDirectories: true)
        try encoder.encode(doc).write(to: apiDir.appendingPathComponent("projects.json"), options: .atomic)

        let keyURL = URL(fileURLWithPath: outputDirectory).appendingPathComponent("\(indexNowKey).txt")
        try Data("\(indexNowKey)\n".utf8).write(to: keyURL, options: .atomic)
    }

    static func llmsSections(repos: [String: StudioGitHubRepo]) -> [LLMsSection] {
        let ranked = StudioGitHub.rankedRepos(from: repos)
        let repoLinks = ranked.map { _, repo -> LLMsSection.Link in
            var bits: [String] = []
            if !repo.description.isEmpty { bits.append(repo.description) }
            if let lang = repo.primaryLanguage { bits.append("[\(lang)]") }
            if let stars = repo.stars, stars > 0 { bits.append("★\(stars)") }
            if let home = repo.homepage { bits.append("Live: \(home)") }
            return LLMsSection.Link(repo.name, url: repo.githubURL, summary: bits.joined(separator: " "))
        }
        let related = LLMsSection(
            heading: "Related Services",
            links: [
                LLMsSection.Link(
                    "Apple Developer Documentation (apple-docs.everest.mt)",
                    url: "https://apple-docs.everest.mt/",
                    summary: "Public searchable mirror, API, and MCP server for Apple developer docs & SF Symbols."
                ),
                LLMsSection.Link(
                    "Guillaume Coquard (gcqd.fr)",
                    url: "https://gcqd.fr/",
                    summary: "Founder portfolio, CV, and personal Swift open-source ecosystem."
                ),
                LLMsSection.Link(
                    "Studio Repositories JSON Catalog",
                    url: "https://aemi.studio/api/projects.json",
                    summary: "Machine-readable ranked index of all \(ranked.count) public Aemi-Studio repositories."
                )
            ]
        )
        return [
            LLMsSection(heading: "Open-Source Repositories (GitHub)", links: repoLinks),
            related
        ]
    }

    static func catalogJSONLD(repos: [String: StudioGitHubRepo]) -> String? {
        let ranked = StudioGitHub.rankedRepos(from: repos)
        guard !ranked.isEmpty else { return nil }
        let org: [String: Any] = [
            "@type": "Organization",
            "name": "Aemi Studio",
            "url": "https://aemi.studio"
        ]
        let items: [[String: Any]] = ranked.enumerated()
            .map { idx, entry in
                var code: [String: Any] = [
                    "@type": "SoftwareSourceCode",
                    "name": entry.repo.name,
                    "codeRepository": entry.repo.githubURL,
                    "dateModified": entry.repo.pushed,
                    "author": org
                ]
                if !entry.repo.description.isEmpty { code["description"] = entry.repo.description }
                if let home = entry.repo.homepage { code["url"] = home }
                if let lang = entry.repo.primaryLanguage { code["programmingLanguage"] = lang }
                return [
                    "@type": "ListItem",
                    "position": idx + 1,
                    "item": code
                ]
            }
        let doc: [String: Any] = [
            "@context": "https://schema.org",
            "@type": "ItemList",
            "name": "Aemi Studio Open-Source Repositories",
            "numberOfItems": items.count,
            "itemListElement": items
        ]
        guard
            let data = try? JSONSerialization.data(
                withJSONObject: doc,
                options: [.sortedKeys, .withoutEscapingSlashes]
            ),
            let json = String(data: data, encoding: .utf8)
        else { return nil }
        return json.replacingOccurrences(of: "</", with: "<\\/")
    }
}
