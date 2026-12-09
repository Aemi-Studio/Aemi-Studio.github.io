internal import Esperluette
internal import Foundation

enum StudioOpenGraph {
    static func cards(in context: SiteBuildContext) -> [OpenGraphCardSpec] {
        let brand = OpenGraphBrand(bold: "aemi", light: "studio", host: "aemi.studio")
        let ogDir = "\(context.outputDirectory)/assets/og"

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
            let iconDisk = "\(context.rootDirectory)\(project.icon)"
            for locale in [LocaleIdentifier.english, LocaleIdentifier.french] {
                let isFR = locale.languageCode == "fr"
                let lang = isFR ? "fr" : "en"
                let footer: String =
                    if project.isAcademyLab {
                        "Apple Developer Academy · Lab"
                    } else if let partner = project.partnerName {
                        isFR ? "En partenariat avec \(partner)" : "In partnership with \(partner)"
                    } else if project.isSoon {
                        "TestFlight · aemi.studio\(project.path(for: locale))"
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
        return specs
    }
}
