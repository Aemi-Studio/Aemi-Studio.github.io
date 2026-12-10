internal import Esperluette

struct ContributorsGrid: ScopedView {
    let credits: [Credit]

    func body(in scope: RenderScope) -> some View {
        let locale = scope.effectiveLocaleIdentifier
        return HTMLFlow.ul(classes: ClassList([.cssClass(StudioClasses.people), .cssClass(ThemeClasses.plainList)])) {
            HTMLListItems.forEach(credits) { credit in
                HTMLListItems.li {
                    HTMLFlow.a(href: credit.person.url, classes: .class(StudioClasses.person)) {
                        HTMLInteractiveSafe.img(
                            src: credit.person.avatar,
                            alt: "",
                            width: 40,
                            height: 40
                        )
                        HTMLInteractiveSafe.span {
                            HTMLInteractiveSafe.strong { credit.person.name }
                            HTMLInteractiveSafe.span(classes: .class(StudioClasses.personRole)) {
                                credit.role.text(for: locale)
                            }
                        }
                    }
                }
            }
        }
    }
}
