internal import Esperluette

struct Bilingual: Sendable, Hashable {
    let en: String
    let fr: String

    func text(for locale: LocaleIdentifier) -> String {
        locale.languageCode == "fr" ? fr : en
    }
}

struct Contributor: Sendable, Hashable {
    let id: String
    let name: String
    let avatar: String
    let url: String
}

struct Credit: Sendable, Hashable {
    let personID: String
    let role: Bilingual
}

enum AppMedia: Sendable, Hashable {
    case image(src: String, width: Int, height: Int)
    case video(webm: String, mp4: String)
}

struct StudioProject: Sendable, Hashable {
    enum Section: Sendable, Hashable { case apps, lab }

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
    let githubRepo: String?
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
    static let people: [String: Contributor] = Dictionary(
        uniqueKeysWithValues: [
            Contributor(id: "guco", name: "Guillaume Coquard", avatar: "/assets/images/people/people-guco.webp", url: "https://gcqd.fr"),
            Contributor(id: "gica", name: "Giuseppe Casillo", avatar: "/assets/images/people/people-gica.webp", url: "https://github.com/joee-ca"),
            Contributor(id: "yjki", name: "Yun Jae “Mikayla” Kim", avatar: "/assets/images/people/people-yjki.webp", url: "https://www.mikaylakim.com/"),
            Contributor(id: "albo", name: "Alessandro Bortoluzzi", avatar: "/assets/images/people/people-albo.webp", url: "https://bento.me/bortoluzzi"),
            Contributor(id: "soko", name: "Solomiya Koval", avatar: "/assets/images/people/people-soko.webp", url: "https://www.linkedin.com/in/solomiya-koval-4b6617206/"),
            Contributor(id: "such", name: "Suyeon Cho", avatar: "/assets/images/people/people-such.webp", url: "https://www.linkedin.com/in/su-yeon-cho/"),
            Contributor(id: "eles", name: "Eleonora Esposito", avatar: "/assets/images/people/people-eles.webp", url: "https://www.linkedin.com/in/eleonora-esposito-17bb10225/"),
            Contributor(id: "anab", name: "Antonio Abbatiello", avatar: "/assets/images/people/people-anab.webp", url: "https://bento.me/t0ny"),
            Contributor(id: "dome", name: "Domenico Mennillo", avatar: "/assets/images/people/people-dome.webp", url: "https://github.com/Dom-mennillo2"),
            Contributor(id: "fiju", name: "Firdavs Juraev", avatar: "/assets/images/people/people-fiju.webp", url: "https://github.com/FeeJey"),
            Contributor(id: "luga", name: "Luca Gargiulo", avatar: "/assets/images/people/people-luga.webp", url: "https://github.com/Anz0taken"),
            Contributor(id: "stdr", name: "Stefano Da Rosa", avatar: "/assets/images/people/people-stdr.webp", url: "https://bento.me/stefanoderosa"),
            Contributor(id: "shma", name: "Shohjakhon Mamadaliev", avatar: "/assets/images/people/people-shma.webp", url: "https://bento.me/shox")
        ].map { ($0.id, $0) }
    )

    static let studioTeam: [Credit] = [
        Credit(personID: "guco", role: Bilingual(en: "Development & design", fr: "Développement & design")),
        Credit(personID: "gica", role: Bilingual(en: "Development", fr: "Développement"))
    ]

    static let projects: [StudioProject] = [
        StudioProject(
            slug: "cami",
            routeBase: "/cami",
            name: "Cami Calendar",
            icon: "/assets/images/icon-cami.webp",
            section: .apps,
            subtitle: Bilingual(en: "Native calendar widget", fr: "Widget calendrier natif"),
            shelfLine: Bilingual(
                en: "A better calendar widget for iPhone, iPad and Mac.",
                fr: "Un widget calendrier plus clair pour iPhone, iPad et Mac."
            ),
            body: Bilingual(
                en: "Cami Calendar is a native, better calendar widget for iPhone, iPad and Mac.",
                fr: "Cami Calendar est un widget calendrier natif plus clair pour iPhone, iPad et Mac."
            ),
            isSoon: false,
            isAcademyLab: false,
            partnerName: nil,
            partnerURL: nil,
            appStoreURL: "https://apps.apple.com/app/cami-calendar/id6472549901",
            testFlightURL: "https://testflight.apple.com/join/9CWelfzJ",
            githubRepo: "Aemi-Studio/Cami",
            githubURL: "https://github.com/Aemi-Studio/Cami",
            media: [],
            team: [],
            earlierContributors: [],
            contributors: [Credit(personID: "guco", role: Bilingual(en: "Developer & designer", fr: "Développeur & designer"))]
        ),
        StudioProject(
            slug: "nad",
            routeBase: "/nad",
            name: "Nad",
            icon: "/assets/images/icon-nad.webp",
            section: .apps,
            subtitle: Bilingual(en: "Ad & tracker blocker for Safari", fr: "Bloqueur de pubs & trackers pour Safari"),
            shelfLine: Bilingual(
                en: "Blocks ads and trackers in Safari, on iPhone, iPad and Mac. In partnership with Aploide.",
                fr: "Bloque pubs et trackers dans Safari, sur iPhone, iPad et Mac. En partenariat avec Aploide."
            ),
            body: Bilingual(
                en: "Nad blocks ads and trackers in Safari, on iPhone, iPad and Mac.",
                fr: "Nad bloque les pubs et les trackers dans Safari, sur iPhone, iPad et Mac."
            ),
            isSoon: false,
            isAcademyLab: false,
            partnerName: "Aploide",
            partnerURL: "https://aploi.de",
            appStoreURL: "https://apps.apple.com/app/nad/id6661016989",
            testFlightURL: "https://testflight.apple.com/join/WtcmUa6d",
            githubRepo: "Aemi-Studio/Nad",
            githubURL: "https://github.com/Aemi-Studio/Nad",
            media: (1 ... 19).map { idx in
                let dims: (Int, Int) =
                    switch idx {
                    case 5: (2137, 4623)
                    case 1 ... 10: (1290, 2796)
                    case 11 ... 16: (2732, 2048)
                    case 17: (2732, 2049)
                    default: (2880, 1800)
                    }
                return .image(src: "/assets/images/attachment/nad/Capture-\(idx).webp", width: dims.0, height: dims.1)
            },
            team: [],
            earlierContributors: [],
            contributors: [Credit(personID: "guco", role: Bilingual(en: "Developer & designer", fr: "Développeur & designer"))]
        ),
        StudioProject(
            slug: "stations",
            routeBase: "/stations",
            name: "Stations",
            icon: "/assets/images/icon-stations.webp",
            section: .apps,
            subtitle: Bilingual(en: "People’s radio", fr: "La radio des gens"),
            shelfLine: Bilingual(
                en: "People’s radio: find music by listening to people nearby.",
                fr: "La radio des gens\u{202F}: découvrez de la musique en écoutant ce qui joue autour de vous."
            ),
            body: Bilingual(
                en: "Stations lets you discover music by sharing and listening to people nearby, on iPhone, iPad and Mac.",
                fr: "Stations permet de découvrir de la musique en partageant et en écoutant ce qui joue autour de vous, sur iPhone, iPad et Mac."
            ),
            isSoon: true,
            isAcademyLab: false,
            partnerName: nil,
            partnerURL: nil,
            appStoreURL: nil,
            testFlightURL: "https://testflight.apple.com/join/uzevY3vq",
            githubRepo: nil,
            githubURL: nil,
            media: [],
            team: [
                Credit(personID: "guco", role: Bilingual(en: "Lead developer & lead designer", fr: "Lead développeur & lead designer"))
            ],
            earlierContributors: [
                Credit(personID: "yjki", role: Bilingual(en: "Project manager & developer", fr: "Cheffe de projet & développeuse")),
                Credit(personID: "gica", role: Bilingual(en: "Developer", fr: "Développeur")),
                Credit(personID: "albo", role: Bilingual(en: "Designer", fr: "Designer")),
                Credit(personID: "soko", role: Bilingual(en: "Researcher & analyst", fr: "Chercheuse & analyste")),
                Credit(personID: "such", role: Bilingual(en: "Researcher", fr: "Chercheuse"))
            ],
            contributors: []
        ),
        StudioProject(
            slug: "pasitea",
            routeBase: "/lab/pasitea",
            name: "Pasitea",
            icon: "/assets/images/icon-pasitea.webp",
            section: .lab,
            subtitle: Bilingual(en: "Calming techniques & journal", fr: "Exercices d’apaisement & journal"),
            shelfLine: Bilingual(
                en: "Calming techniques and a journal for panic attacks and stress.",
                fr: "Exercices d’apaisement et journal pour les crises d’angoisse et le stress."
            ),
            body: Bilingual(
                en: "Pasitea helps people dealing with panic attacks or stress through calming exercises and journaling.",
                fr: "Pasitea aide les personnes sujettes aux crises d’angoisse ou au stress grâce à des exercices d’apaisement et un journal."
            ),
            isSoon: false,
            isAcademyLab: true,
            partnerName: nil,
            partnerURL: nil,
            appStoreURL: nil,
            testFlightURL: "https://testflight.apple.com/join/OFtGX8Oy",
            githubRepo: nil,
            githubURL: "https://github.com/Aemi-Studio/Pasitea",
            media: [
                .image(src: "/assets/images/attachment/pasitea/Capture_1.webp", width: 1170, height: 2532),
                .image(src: "/assets/images/attachment/pasitea/Capture_2.webp", width: 1170, height: 2532),
                .image(src: "/assets/images/attachment/pasitea/Capture_3.webp", width: 1170, height: 2532),
                .image(src: "/assets/images/attachment/pasitea/Capture_4.webp", width: 1170, height: 2532),
                .video(
                    webm: "/assets/images/attachment/pasitea/Capture_5.webm",
                    mp4: "/assets/images/attachment/pasitea/Capture_5.mp4"
                ),
                .image(src: "/assets/images/attachment/pasitea/Capture_6.webp", width: 1170, height: 2532),
                .image(src: "/assets/images/attachment/pasitea/Capture_7.webp", width: 1170, height: 2532),
                .image(src: "/assets/images/attachment/pasitea/Capture_8.webp", width: 1170, height: 2532),
                .image(src: "/assets/images/attachment/pasitea/Capture_9.webp", width: 1170, height: 2532)
            ],
            team: [],
            earlierContributors: [],
            contributors: [
                Credit(personID: "guco", role: Bilingual(en: "Lead developer & lead designer", fr: "Lead développeur & lead designer")),
                Credit(personID: "eles", role: Bilingual(en: "Designer & researcher", fr: "Designer & chercheuse")),
                Credit(personID: "anab", role: Bilingual(en: "Developer", fr: "Développeur")),
                Credit(personID: "dome", role: Bilingual(en: "Researcher", fr: "Chercheur")),
                Credit(personID: "fiju", role: Bilingual(en: "Researcher", fr: "Chercheur"))
            ]
        ),
        StudioProject(
            slug: "bilbary",
            routeBase: "/lab/bilbary",
            name: "Bilbary",
            icon: "/assets/images/icon-bilbary.webp",
            section: .lab,
            subtitle: Bilingual(en: "Daily reading habit", fr: "Lecture quotidienne"),
            shelfLine: Bilingual(
                en: "Swaps doomscrolling for reading, one paragraph a day.",
                fr: "Remplace le doomscrolling par la lecture, un paragraphe par jour."
            ),
            body: Bilingual(
                en: "Bilbary replaces doomscrolling with a daily reading habit, one paragraph at a time.",
                fr: "Bilbary remplace le doomscrolling par une habitude de lecture quotidienne, un paragraphe par jour."
            ),
            isSoon: false,
            isAcademyLab: true,
            partnerName: nil,
            partnerURL: nil,
            appStoreURL: nil,
            testFlightURL: "https://testflight.apple.com/join/CRZpt2m3",
            githubRepo: nil,
            githubURL: "https://github.com/Aemi-Studio/Bilbary",
            media: (1 ... 17).map { idx in
                .image(src: "/assets/images/attachment/bilbary/capture_\(idx).webp", width: 2611, height: 1890)
            },
            team: [],
            earlierContributors: [],
            contributors: [
                Credit(personID: "yjki", role: Bilingual(en: "Project manager & developer", fr: "Cheffe de projet & développeuse")),
                Credit(personID: "guco", role: Bilingual(en: "Lead developer & lead designer", fr: "Lead développeur & lead designer")),
                Credit(personID: "luga", role: Bilingual(en: "Developer", fr: "Développeur")),
                Credit(personID: "stdr", role: Bilingual(en: "Designer", fr: "Designer")),
                Credit(personID: "shma", role: Bilingual(en: "Developer", fr: "Développeur"))
            ]
        )
    ]
}
