internal import Esperluette

/// Preloaded repository snapshot store backed by `_data/github.json`.
struct StudioReposStore: SiteStore {
    static var provider: some DataProvider<[String: StudioGitHubRepo]> {
        FileProvider<[String: StudioGitHubRepo]>.dataJSON("github.json")
    }

    static var defaultValue: [String: StudioGitHubRepo] { [:] }
}
