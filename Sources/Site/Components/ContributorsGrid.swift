internal import Esperluette

struct ContributorsGrid: View {
    @Environment(\.localeIdentifier) private var locale
    let credits: [Credit]

    var body: some View {
        ul {
            for credit in credits {
                li {
                    a(href: credit.person.url) {
                        img(src: credit.person.avatar, alt: "", width: 40, height: 40)
                        span {
                            strong(credit.person.name)
                            span(credit.role.text(for: locale)).class(StudioClasses.personRole)
                        }
                    }
                    .class(StudioClasses.person)
                }
            }
        }
        .class(StudioClasses.people, ThemeClasses.plainList)
    }
}
