internal import Esperluette
internal import Foundation

struct StudioProject: Sendable, Hashable {
    enum Section: String, Decodable, Sendable, Hashable { case apps, lab }

    let slug: String
    let routeBase: String
    let name: String
    let icon: String
    let section: Section
    let subtitle: Bilingual
    let shelfLine: Bilingual
    let body: Bilingual
    let isSoon: Bool
    let isAcademyLab: Bool
    let partnerName: String?
    let partnerURL: String?
    let appStoreURL: String?
    let testFlightURL: String?
    let githubURL: String?
    let media: [AppMedia]
    let team: [Credit]
    let earlierContributors: [Credit]
    let contributors: [Credit]

    func path(for locale: LocaleIdentifier) -> String {
        locale.languageCode == "fr" ? "/fr\(routeBase)" : routeBase
    }
}

enum StudioCatalog {
    private struct RawCatalog: Decodable {
        struct RawPerson: Decodable { let id, name, url: String }
        struct RawCredit: Decodable { let id, role: String }
        struct RawProject: Decodable {
            let slug, name: String
            let section: StudioProject.Section
            let subtitle, shelfLine, body: Bilingual
            let isSoon: Bool?
            let partnerName, partnerURL, appStoreURL, testFlightURL, githubURL: String?
            let team, earlier, contributors: [RawCredit]?
        }
        let people: [RawPerson]
        let projects: [RawProject]
    }

    private static let roles: [String: Bilingual] = [
        "devDesign": Bilingual(en: "Development & design", fr: "Développement & design"),
        "design": Bilingual(en: "Design", fr: "Design"),
        "dev": Bilingual(en: "Development", fr: "Développement")
    ]

    static let projects: [StudioProject] = loadProjects()
    static var apps: [StudioProject] { projects.filter { $0.section == .apps } }
    static var lab: [StudioProject] { projects.filter { $0.section == .lab } }

    private static func loadProjects() -> [StudioProject] {
        guard
            let url = Bundle.module.url(forResource: "catalog", withExtension: "json"),
            let data = try? Data(contentsOf: url),
            let raw = try? JSONDecoder().decode(RawCatalog.self, from: data)
        else { return [] }

        var peopleMap: [String: Person] = [:]
        for p in raw.people {
            peopleMap[p.id] = Person(
                id: p.id,
                name: p.name,
                avatar: "/assets/images/people/people-\(p.id).webp",
                url: p.url
            )
        }
        let resolve: ([RawCatalog.RawCredit]?) -> [Credit] = { list in
            (list ?? [])
                .compactMap { item in
                    guard let person = peopleMap[item.id], let role = roles[item.role] else { return nil }
                    return Credit(person: person, role: role)
                }
        }
        return raw.projects.map { p in
            StudioProject(
                slug: p.slug,
                routeBase: p.section == .lab ? "/lab/\(p.slug)" : "/\(p.slug)",
                name: p.name,
                icon: "/assets/images/icon-\(p.slug).webp",
                section: p.section,
                subtitle: p.subtitle,
                shelfLine: p.shelfLine,
                body: p.body,
                isSoon: p.isSoon ?? false,
                isAcademyLab: p.section == .lab,
                partnerName: p.partnerName,
                partnerURL: p.partnerURL,
                appStoreURL: p.appStoreURL,
                testFlightURL: p.testFlightURL,
                githubURL: p.githubURL,
                media: mediaFor(slug: p.slug),
                team: resolve(p.team),
                earlierContributors: resolve(p.earlier),
                contributors: resolve(p.contributors)
            )
        }
    }

    private static func mediaFor(slug: String) -> [AppMedia] {
        switch slug {
            case "nad":
                return (1 ... 19)
                    .map { idx in
                        let dims: (Int, Int) =
                            switch idx {
                                case 5: (2137, 4623)
                                case 1 ... 10: (1290, 2796)
                                case 11 ... 16: (2732, 2048)
                                case 17: (2732, 2049)
                                default: (2880, 1800)
                            }
                        return .image(
                            src: "/assets/images/attachment/nad/Capture-\(idx).webp",
                            width: dims.0,
                            height: dims.1
                        )
                    }
            case "pasitea":
                return (1 ... 9)
                    .map { idx in
                        if idx == 5 {
                            return .video(
                                webm: "/assets/images/attachment/pasitea/Capture_5.webm",
                                mp4: "/assets/images/attachment/pasitea/Capture_5.mp4"
                            )
                        }
                        return .image(
                            src: "/assets/images/attachment/pasitea/Capture_\(idx).webp",
                            width: 1170,
                            height: 2532
                        )
                    }
            case "bilbary":
                return (1 ... 17)
                    .map {
                        .image(src: "/assets/images/attachment/bilbary/capture_\($0).webp", width: 2611, height: 1890)
                    }
            default:
                return []
        }
    }
}
