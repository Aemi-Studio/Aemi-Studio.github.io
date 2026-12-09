internal import Esperluette

struct Bilingual: Decodable, Sendable, Hashable {
    let en: String
    let fr: String

    func text(for locale: LocaleIdentifier) -> String {
        locale.languageCode == "fr" ? fr : en
    }
}

struct Person: Sendable, Hashable {
    let id: String
    let name: String
    let avatar: String
    let url: String
}

struct Credit: Sendable, Hashable {
    let person: Person
    let role: Bilingual
}

enum AppMedia: Sendable, Hashable {
    case image(src: String, width: Int, height: Int)
    case video(webm: String, mp4: String)
}
