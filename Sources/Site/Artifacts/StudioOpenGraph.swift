internal import Esperluette

enum StudioOpenGraph {
    static func cards(in context: SiteBuildContext) -> [OpenGraphCardSpec] {
        let brand = OpenGraphBrand(bold: "aemi", light: "studio", host: "aemi.studio")
        let ogDir = "\(context.outputDirectory)/assets/og"
        let homeIcons = StudioCatalog.apps.map { "\(context.rootDirectory)\($0.icon)" }

        var specs: [OpenGraphCardSpec] = [LocaleIdentifier.english, .french]
            .flatMap { locale -> [OpenGraphCardSpec] in
                let lang = locale.languageCode
                return [
                    OpenGraphCardSpec(
                        outputPath: "\(ogDir)/home-\(lang).png",
                        brand: brand,
                        title: "aemistudio",
                        subtitle: L10n.string(.metaHomeDescription, locale: locale),
                        footer: "Cami Calendar · Nad · Stations",
                        style: OpenGraphCardStyle(
                            showcaseIcons: homeIcons,
                            brandHeroMode: true
                        )
                    ),
                    OpenGraphCardSpec(
                        outputPath: "\(ogDir)/privacy-\(lang).png",
                        brand: brand,
                        eyebrow: L10n.string(.navPrivacy, locale: locale),
                        title: L10n.string(.studioPrivacyStatement, locale: locale),
                        subtitle: L10n.string(.ogPrivacySubtitle, locale: locale),
                        footer: "aemi.studio\(lang == "fr" ? "/fr" : "")/privacy"
                    )
                ]
            }

        for project in StudioCatalog.projects {
            let iconDiskPath = "\(context.rootDirectory)\(project.icon)"
            for locale in [LocaleIdentifier.english, .french] {
                let eyebrow =
                    project.section == .lab
                    ? L10n.string(.navLab, locale: locale)
                    : (project.isSoon
                        ? L10n.string(.studioSoon, locale: locale) : L10n.string(.navApps, locale: locale))
                specs.append(
                    OpenGraphCardSpec(
                        outputPath: "\(ogDir)/\(project.slug)-\(locale.languageCode).png",
                        brand: brand,
                        eyebrow: eyebrow,
                        title: project.name,
                        subtitle: project.subtitle.text(for: locale),
                        footer: "aemi.studio\(project.path(for: locale))",
                        iconPath: iconDiskPath
                    )
                )
            }
        }
        return specs
    }
}
