internal import Esperluette

/// Central typed registry of studio host, API/asset paths, and canonical external references.
enum StudioURLs {
    static let host = "aemi.studio"
    static let apiProjectsPath = "/api/projects.json"
    static let indexNowPath = "/\(ProjectCatalogExports.indexNowKey).txt"
    static let githubOrg = "https://github.com/Aemi-Studio"
    static let appleDocs = "https://apple-docs.everest.mt"
    static let gcqd = "https://gcqd.fr"
    static let contactEmail = "mailto:public@aemi.studio"

    static func openGraphImage(_ slug: String, locale: LocaleIdentifier) -> String {
        "/assets/og/\(slug)-\(locale.languageCode).png"
    }
}
