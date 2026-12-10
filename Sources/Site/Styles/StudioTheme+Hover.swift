internal import Esperluette

extension StudioTheme {
    /// Unified 3-tier hover taxonomy and inter-row divider dissolution for `aemi.studio` (v3 statement DSL).
    static var hoverTaxonomySheet: AemiCSS.StyleSheet {
        ThemeStyleSheet.squirclePillRules(
            for: [
                .compound([.element("a"), .class(StudioClasses.appStatus)]),
                .element("dd") >> .element("a"),
                (.element("main") > .class(StudioClasses.sectionNote)) >> .element("a")
            ],
            in: .overrides
        )
            + ThemeStyleSheet.prosePillRules(
                for: [
                    .class(StudioClasses.lede) >> .element("a"),
                    .class(ThemeClasses.ledger).descendant(.element("p")).descendant(.element("a")),
                    .class(StudioClasses.appPartner) >> .element("a"),
                    .class(StudioClasses.footnotes) >> .element("a"),
                    (.element("main") > .element("p")) >> .element("a")
                ],
                in: .overrides
            )
            + StyleSheet {
                Layer(.overrides) {
                    Media(.raw("(hover:hover) and (pointer:fine)")) {
                        Rule(
                            .list([
                                .class(StudioClasses.appRow).hover.before,
                                .class(StudioClasses.appRow).hover + .class(StudioClasses.appRow).before
                            ])
                        ) { opacity(0) }
                    }
                }
            }
    }
}
