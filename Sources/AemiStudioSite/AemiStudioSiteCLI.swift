internal import ArgumentParser
internal import Esperluette
internal import Foundation

@main
struct AemiStudioSiteCLI: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "AemiStudioSite",
        abstract: "Build the bilingual aemi.studio static site with Esperluette."
    )

    @Option(name: .shortAndLong, help: "Output directory for the built static site.")
    var output: String = "dist"

    @Flag(name: .long, help: "Emit readable debug class names instead of compacted release classes.")
    var debug: Bool = false

    func run() throws {
        let root = FileManager.default.currentDirectoryPath
        let catalogURL = URL(fileURLWithPath: root)
            .appendingPathComponent("Sources/AemiStudioSite/Localizable.xcstrings")
        let catalog = try StringCatalog.decode(from: Array(try Data(contentsOf: catalogURL)))
        let l10nIssues = catalog.audit(requiredLocales: [.english, .french])
        if !l10nIssues.isEmpty {
            FileHandle.standardError.write(Data("localization audit failed: \(l10nIssues)\n".utf8))
            throw ExitCode.failure
        }

        var catalogs = StringCatalogRegistry()
        catalogs.register(catalog)
        let symbols = try SymbolCache(directoryPath: "\(root)/.esperluette/symbols").loadRegistry()

        var env = EnvironmentValues()
        env.stringCatalogs = catalogs
        env.symbols = symbols

        let redirects = loadRedirects(from: "\(root)/_redirects")
        let pages = buildEntries()
        let config = SiteBuildConfig(
            title: "Aemi Studio",
            summary: "Apps for iPhone, iPad and Mac.",
            siteHost: "aemi.studio",
            siteBaseURL: "https://aemi.studio",
            mode: debug ? .debug : .release,
            baseStyles: StudioStyles.rules,
            environment: env,
            redirects: redirects
        )

        let outPath = URL(fileURLWithPath: root).appendingPathComponent(output).path
        let report = try SiteBuilder.build(pages: pages, config: config, outputDirectory: outPath)
        try copyStaticAssets(root: root, output: outPath)
        try generateOpenGraphImages(root: root, output: outPath)

        for finding in report.auditFindings {
            print("[\(finding.severity)] \(finding.path) (\(finding.rule)): \(finding.message)")
        }
        print("Built aemi.studio -> \(output)/ (\(pages.count) pages, \(report.emittedFiles.count) emitted files, \(report.auditFindings.count) findings)")
        if report.hasErrors {
            throw ExitCode.failure
        }
    }

    private func buildEntries() -> [SitePageEntry] {
        var entries: [SitePageEntry] = []
        for locale in [LocaleIdentifier.english, LocaleIdentifier.french] {
            let isFR = locale.languageCode == "fr"
            let homeRoute = RouteContext(
                siteHost: "aemi.studio",
                siteBaseURL: "https://aemi.studio",
                path: isFR ? "/fr/" : "/",
                locale: locale,
                alternateLocales: [.english: "/", .french: "/fr/"]
            )
            entries.append(SitePageEntry(StudioHomePage(locale: locale), route: homeRoute, section: "pages"))

            let privacyRoute = RouteContext(
                siteHost: "aemi.studio",
                siteBaseURL: "https://aemi.studio",
                path: isFR ? "/fr/privacy" : "/privacy",
                locale: locale,
                alternateLocales: [.english: "/privacy", .french: "/fr/privacy"]
            )
            entries.append(SitePageEntry(StudioPrivacyPage(locale: locale), route: privacyRoute, section: "pages"))

            for project in StudioCatalog.projects {
                let route = RouteContext(
                    siteHost: "aemi.studio",
                    siteBaseURL: "https://aemi.studio",
                    path: project.path(for: locale),
                    locale: locale,
                    alternateLocales: [.english: project.path(for: .english), .french: project.path(for: .french)]
                )
                let section = project.section == .apps ? "apps" : "lab"
                entries.append(SitePageEntry(StudioProjectPage(project: project, locale: locale), route: route, section: section))
            }
        }
        let notFoundRoute = RouteContext(
            siteHost: "aemi.studio",
            siteBaseURL: "https://aemi.studio",
            path: "/404.html",
            locale: .english
        )
        entries.append(SitePageEntry(StudioNotFoundPage(), route: notFoundRoute, section: "error"))
        return entries
    }

    private func loadRedirects(from path: String) -> [RedirectRule] {
        guard let raw = try? String(contentsOfFile: path, encoding: .utf8) else { return [] }
        return raw.split(separator: "\n").compactMap { line -> RedirectRule? in
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard !trimmed.isEmpty, !trimmed.hasPrefix("#") else { return nil }
            let parts = trimmed.split(whereSeparator: { $0 == " " || $0 == "\t" })
            guard parts.count >= 2 else { return nil }
            let status = parts.count >= 3 ? (Int(parts[2]) ?? 301) : 301
            return RedirectRule(from: String(parts[0]), to: String(parts[1]), status: status)
        }
    }

    private func copyStaticAssets(root: String, output: String) throws {
        let fm = FileManager.default
        let assetsSrc = "\(root)/assets"
        let assetsDst = "\(output)/assets"
        if fm.fileExists(atPath: assetsSrc) {
            try fm.createDirectory(atPath: assetsDst, withIntermediateDirectories: true)
            for item in try fm.contentsOfDirectory(atPath: assetsSrc) {
                let src = "\(assetsSrc)/\(item)"
                let dst = "\(assetsDst)/\(item)"
                if fm.fileExists(atPath: dst) { try fm.removeItem(atPath: dst) }
                try fm.copyItem(atPath: src, toPath: dst)
            }
        }
        for name in ["favicon.ico", ".well-known"] {
            let src = "\(root)/\(name)"
            let dst = "\(output)/\(name)"
            guard fm.fileExists(atPath: src) else { continue }
            if fm.fileExists(atPath: dst) { try fm.removeItem(atPath: dst) }
            try fm.copyItem(atPath: src, toPath: dst)
        }
    }

    private func generateOpenGraphImages(root: String, output: String) throws {
        let brand = OpenGraphBrand(bold: "aemi", light: "studio", host: "aemi.studio")
        let ogDir = "\(output)/assets/og"
        var specs: [OpenGraphCardSpec] = [
            OpenGraphCardSpec(
                outputPath: "\(ogDir)/home-en.png",
                brand: brand,
                title: "Aemi Studio",
                subtitle: "Apps for iPhone, iPad and Mac.",
                footer: "Cami Calendar · Nad · Stations"
            ),
            OpenGraphCardSpec(
                outputPath: "\(ogDir)/home-fr.png",
                brand: brand,
                title: "Aemi Studio",
                subtitle: "Apps pour iPhone, iPad et Mac.",
                footer: "Cami Calendar · Nad · Stations"
            ),
            OpenGraphCardSpec(
                outputPath: "\(ogDir)/privacy-en.png",
                brand: brand,
                eyebrow: "Privacy",
                title: "Privacy policy",
                subtitle: "Our apps don’t store, sell or share any of our users’ data.",
                footer: "public@aemi.studio · aemi.studio/privacy"
            ),
            OpenGraphCardSpec(
                outputPath: "\(ogDir)/privacy-fr.png",
                brand: brand,
                eyebrow: "Confidentialité",
                title: "Politique de confidentialité",
                subtitle: "Nos apps ne stockent, ne vendent ni ne partagent aucune donnée.",
                footer: "public@aemi.studio · aemi.studio/fr/privacy"
            )
        ]

        for project in StudioCatalog.projects {
            let iconDisk = "\(root)\(project.icon)"
            for locale in [LocaleIdentifier.english, LocaleIdentifier.french] {
                let isFR = locale.languageCode == "fr"
                let lang = isFR ? "fr" : "en"
                let footer: String =
                    if project.isAcademyLab {
                        "Apple Developer Academy · Lab"
                    } else if let partner = project.partnerName {
                        isFR ? "En partenariat avec \(partner)" : "In partnership with \(partner)"
                    } else if project.isSoon {
                        isFR ? "TestFlight · aemi.studio\(project.path(for: locale))" : "TestFlight · aemi.studio\(project.path(for: locale))"
                    } else {
                        "iPhone, iPad & Mac · aemi.studio\(project.path(for: locale))"
                    }
                specs.append(
                    OpenGraphCardSpec(
                        outputPath: "\(ogDir)/\(project.slug)-\(lang).png",
                        brand: brand,
                        title: project.name,
                        subtitle: project.subtitle.text(for: locale),
                        footer: footer,
                        iconPath: FileManager.default.fileExists(atPath: iconDisk) ? iconDisk : nil
                    )
                )
            }
        }

        try OpenGraphGenerator.generate(specs)
        print("Generated \(specs.count) OpenGraph images -> \(output)/assets/og/")
    }
}
