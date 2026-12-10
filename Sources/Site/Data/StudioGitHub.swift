internal import Esperluette
internal import Foundation

struct StudioGitHubRepo: Decodable, Sendable, Hashable {
    let owner: String
    let name: String
    let description: String
    let homepage: String?
    let topics: [String]?
    let license: String?
    let release: String?
    let pushed: String
    let stars: Int?
    let weekly: [Int]?
    let languages: [String: Int]

    enum CodingKeys: String, CodingKey {
        case owner, name, description, homepage, topics, license, release, pushed, stars, languages
        case weekly = "weekly_commits"
    }

    var githubURL: String { "https://github.com/\(owner)/\(name)" }

    var primaryLanguage: String? {
        languages.max(by: { $0.value < $1.value })?.key
    }
}

enum StudioGitHub {
    static let excludedRepoNames: Set<String> = [
        "aemi-studio.github.io", ".github",
        "aemiswift", "aemiutilities", "aemiui", "aemiglass"
    ]

    static func loadSnapshot(root: String) -> [String: StudioGitHubRepo] {
        let url = URL(fileURLWithPath: root).appendingPathComponent("_data/github.json")
        guard
            let data = try? Data(contentsOf: url),
            let decoded = try? JSONDecoder().decode([String: StudioGitHubRepo].self, from: data)
        else { return [:] }
        return decoded
    }

    /// Deterministically ranks all public `Aemi-Studio` repositories by recency × stars × recent activity.
    static func rankedRepos(from repos: [String: StudioGitHubRepo]) -> [(key: String, repo: StudioGitHubRepo)] {
        let candidates = repos.compactMap { key, repo -> (key: String, repo: StudioGitHubRepo, pushedDate: Date)? in
            guard
                repo.owner == "Aemi-Studio",
                !excludedRepoNames.contains(repo.name.lowercased()),
                let date = try? Date.ISO8601FormatStyle().parse(repo.pushed)
            else { return nil }
            return (key, repo, date)
        }
        guard let referenceDate = candidates.map(\.pushedDate).max() else { return [] }

        return
            candidates.map { entry -> (score: Double, key: String, repo: StudioGitHubRepo) in
                let days = max(0.0, referenceDate.timeIntervalSince(entry.pushedDate) / 86_400.0)
                let recency = pow(0.5, days / 90.0)
                let stars = Double(max(0, entry.repo.stars ?? 0))
                let starWeight = 1.0 + 0.25 * log1p(stars)
                let weekly = entry.repo.weekly ?? []
                let recent12w = weekly.suffix(12).reduce(0, +)
                let year52w = weekly.reduce(0, +)
                let activity = (recent12w + year52w) > 0 ? log1p(Double(recent12w * 2 + year52w)) : 1.0
                return (recency * starWeight * activity, entry.key, entry.repo)
            }
            .sorted { lhs, rhs in
                if lhs.score != rhs.score { return lhs.score > rhs.score }
                if lhs.repo.pushed != rhs.repo.pushed { return lhs.repo.pushed > rhs.repo.pushed }
                return lhs.repo.name < rhs.repo.name
            }
            .map { (key: $0.key, repo: $0.repo) }
    }
}
