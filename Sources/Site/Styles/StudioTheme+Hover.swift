internal import Esperluette

extension StudioTheme {
    /// Unified 3-tier hover taxonomy and inter-row divider dissolution for `aemi.studio`.
    static var hoverTaxonomySheet: AemiCSS.StyleSheet {
        ThemeStyleSheet.squirclePillRules(
            for: [
                .compound([.element("a"), .class(StudioClasses.appStatus)]),
                .class(StudioClasses.sectionNote) >> .element("a")
            ],
            in: .overrides
        )
            + ThemeStyleSheet.prosePillRules(
                for: [
                    .class(StudioClasses.lede) >> .element("a"),
                    .class(StudioClasses.appPartner) >> .element("a"),
                    .class(StudioClasses.footnotes) >> .element("a"),
                    .element("dd") >> .element("a"),
                    (.element("main") > .element("p")) >> .element("a")
                ],
                in: .overrides
            )
            + AemiCSS.StyleSheet {
                .layer(.overrides) {
                    .media(.raw("(hover:hover) and (pointer:fine)")) {
                        .rule(
                            .list([
                                .class(StudioClasses.appRow).hover.before,
                                .class(StudioClasses.appRow).hover + .class(StudioClasses.appRow).before
                            ])
                        ) { .opacity(0) }
                    }
                }
            }
    }
}
