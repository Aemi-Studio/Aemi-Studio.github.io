internal import Esperluette

extension StudioTheme {
    /// Unified 3-tier hover taxonomy and inter-row divider dissolution for `aemi.studio`:
    /// - Tier 1: `.app-row`, `.person` (full-row squircle highlight)
    /// - Tier 2: `.masthead a`, `footer a`, `a.app-status`, `dd a`, standalone `main > .section-note a` (tight squircle pill, no underline)
    /// - Tier 3: `.lede a`, `.ledger p a`, `.app-partner a`, `.footnotes a`, `main > p a` (W1 clone prose pill whose quiet underline dissolves)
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
                    (.class(ThemeClasses.ledger) >> .element("p")) >> .element("a"),
                    .class(StudioClasses.appPartner) >> .element("a"),
                    .class(StudioClasses.footnotes) >> .element("a"),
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
