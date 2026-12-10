internal import Esperluette

enum StudioTheme {
    private static var displayTitleSize: CSSLength {
        .clamp(
            min: .rem(1.75),
            preferred: .calc(.rem(1.2) + .vw(2.4)),
            max: .rem(2.75)
        )
    }

    private static func iconShadow(y: Double, blur: Double, alpha: String) -> CSSRuleItem {
        CSSRuleItem.filter(
            .shadow(x: .zero, y: .zero, blur: .px(0.5), color: .literal("rgb(0 0 0/0.22)")),
            .shadow(x: .zero, y: .px(y), blur: .px(blur), color: .literal("rgb(0 0 0/\(alpha))"))
        )
    }

    private static func displayHeading(lineHeight: Double, weight: CSSTypographyValue.FontWeight? = nil) -> CSSRuleItem
    {
        var base = CSSRuleItem.fontFamily(.var(ThemeVars.fontDisplay))
            .fontSize(displayTitleSize)
            .letterSpacing(.em(-0.025))
            .lineHeight(.unitless(lineHeight))
        if let weight { base = base.fontWeight(weight) }
        return base
    }

    private static func flexWrapRow(
        gapBlock: CSSVariable<CSSLength>,
        gapInline: CSSVariable<CSSLength>
    ) -> CSSRuleItem {
        CSSRuleItem.display(.flex)
            .flexWrap(.wrap)
            .gap(.var(gapBlock), .var(gapInline))
    }

    static func appHeadGrid(iconRem: Double, gapVar: CSSVariable<CSSLength>) -> CSSRuleItem {
        CSSRuleItem.gridTemplateColumns(.length(.rem(iconRem)), .length(.fr(1)))
            .gap(.var(gapVar))
            .descendant(.element("img")) { .width(.rem(iconRem)).height(.rem(iconRem)) }
    }

    static func topHairlineRule(pad: CSSVariable<CSSLength>) -> CSSRuleItem {
        CSSRuleItem.padding(.blockStart, .var(pad))
            .border(.blockStart, .px(1), .solid, .var(ThemeVars.rule))
    }

    static var styleSheet: AemiCSS.StyleSheet {
        ThemeStyleSheet.base + overrides + StudioCatalogStyles.sheet + hoverTaxonomySheet + StudioTouchStyles.sheet
    }

    private static var overrides: AemiCSS.StyleSheet {
        AemiCSS.StyleSheet {
            .fontFace(family: "Inter Display Web", url: "/assets/fonts/InterDisplay-Bold.woff2", weight: .bold)
                .fontFace(
                    family: "Inter Display Web",
                    url: "/assets/fonts/InterDisplay-ExtraLight.woff2",
                    weight: .extraLight
                )

                .layer(.base) {
                    // Buttons don't inherit type or color the way links do; lower layer than `.button-primary`.
                    .rule(.element("button")) {
                        .fontFamily(.var(ThemeVars.fontSans))
                            .lineHeight(.unitless(1.5))
                            .color(.inherit)
                    }
                }

                .layer(.overrides) {
                    .rule(.class(StudioClasses.wordmark)) {
                        .fontFamily(.var(ThemeVars.fontDisplay))
                            .fontSize(.rem(1.5))
                            .lineHeight(.unitless(0.9))
                            .letterSpacing(.em(-0.04))
                            .textDecoration(.none)
                            .whiteSpace(.nowrap)
                    }
                    .rule(.class(StudioClasses.wmA)) { .fontWeight(.bold) }
                    .rule(.class(StudioClasses.wmB)) { .fontWeight(.extraLight).letterSpacing(.em(-0.03)) }
                    .rule(.class(StudioClasses.lede)) {
                        .color(.var(ThemeVars.muted))
                            .maxWidth(.em(34))
                            .margin(.blockEnd, .var(ThemeVars.space6))
                    }
                    .rule(.class(StudioClasses.appRow)) {
                        ThemeStyleSheet.squircleRowHighlight
                        CSSRuleItem.position(.relative)
                            .zIndex(0)
                            .display(.grid)
                            .gridTemplateColumns(.length(.rem(3.25)), .length(.fr(1)), .length(.auto))
                            .gap(.column, .var(ThemeVars.space4))
                            .alignItems(.center)
                            .padding(.block, .rem(0.65))
                            .media(.raw("(hover:hover) and (pointer:fine)")) {
                                .padding(.inline, .rem(0.65)).margin(.inline, .rem(-0.65))
                            }
                            .firstChild {
                                .padding(.blockStart, .zero)
                                    .media(.raw("(hover:hover) and (pointer:fine)")) {
                                        .padding(.blockStart, .rem(0.4)).margin(.blockStart, .rem(-0.4))
                                    }
                            }
                            .adjacentSibling(.class(StudioClasses.appRow)) {
                                .before {
                                    .content(.string(""))
                                        .position(.absolute)
                                        .inset(.blockStart, .px(0))
                                        .inset(.inline, .zero)
                                        .height(.px(1))
                                        .borderRadius(.zero)
                                        .background(.var(ThemeVars.rule))
                                        .pointerEvents(.none)
                                        .transition("opacity", .ms(140), .ease)
                                        .media(.raw("(prefers-reduced-motion:reduce)")) {
                                            .custom("transition", "none")
                                        }
                                        .media(.raw("(hover:hover) and (pointer:fine)")) {
                                            .inset(.inline, .rem(0.65))
                                        }
                                }
                            }
                            .descendant(.element("img")) {
                                CSSRuleItem.width(.rem(3.25)).height(.rem(3.25))
                                iconShadow(y: 1, blur: 2, alpha: "0.08")
                            }
                    }
                    .rule(.class(StudioClasses.appTitle)) {
                        .display(.block)
                            .fontWeight(.medium)
                            .textDecoration(.none)
                            .after { .content(.string("")).position(.absolute).inset(.zero) }
                    }
                    .rule(.class(StudioClasses.appDesc), .class(StudioClasses.personRole)) {
                        .display(.block)
                            .color(.var(ThemeVars.muted))
                            .fontSize(.rem(0.8125))
                    }
                    .rule(.class(StudioClasses.appStatus)) {
                        .position(.relative)
                            .zIndex(1)
                            .fontSize(.rem(0.8125))
                            .color(.var(ThemeVars.fg))
                            .whiteSpace(.nowrap)
                            .textDecoration(.none)
                    }
                    .rule(.class(StudioClasses.appHead), .class(StudioClasses.privacyDl)) { .display(.grid) }
                    .rule(.class(StudioClasses.appHead)) {
                        appHeadGrid(iconRem: 6, gapVar: ThemeVars.space5)
                        CSSRuleItem.alignItems(.center)
                            .descendant(.element("img")) { iconShadow(y: 2, blur: 6, alpha: "0.1") }
                            .descendant(.element("h1")) { displayHeading(lineHeight: 1) }
                            .descendant(.element("p")) { .color(.var(ThemeVars.muted)).margin(.blockStart, .rem(0.25)) }
                            .adjacentSibling(.element("p")) { .margin(.blockStart, .var(ThemeVars.space5)) }
                    }
                    .rule(.class(StudioClasses.appSubRow)) {
                        flexWrapRow(gapBlock: ThemeVars.space2, gapInline: ThemeVars.space3)
                        CSSRuleItem.alignItems(.center)
                            .margin(.blockStart, .rem(0.25))
                            .descendant(.element("p")) { .margin(.zero) }
                    }
                    .rule(.class(StudioClasses.appBadge)) {
                        .display(.inlineFlex)
                            .alignItems(.center)
                            .fontSize(.rem(0.75))
                            .fontWeight(.medium)
                            .lineHeight(.unitless(1))
                            .letterSpacing(.var(ThemeVars.trackSmall))
                            .color(.var(ThemeVars.muted))
                            .background(.var(ThemeVars.surface))
                            .border(.px(1), .solid, .var(ThemeVars.rule))
                            .borderRadius(.px(999))
                            .padding(.rem(0.28), .rem(0.6))
                            .descendant(.element("sup")) {
                                .lineHeight(.unitless(0))
                                    .margin(.inlineStart, .em(0.08))
                            }
                    }
                    .rule(
                        .class(StudioClasses.appPartner),
                        .class(StudioClasses.sectionNote),
                        .class(StudioClasses.footnotes)
                    ) {
                        .fontSize(.rem(0.8125))
                            .color(.var(ThemeVars.muted))
                    }
                    .rule(.class(StudioClasses.appPartner), .class(StudioClasses.sectionNote)) {
                        .descendant(.element("a")) { .color(.var(ThemeVars.fg)) }
                    }
                    .rule(.class(StudioClasses.appPartner)) { .margin(.blockStart, .var(ThemeVars.space2)) }
                    .rule(.class(StudioClasses.sectionNote)) { .margin(.blockStart, .var(ThemeVars.space3)) }
                    .rule(.compound([.class(ThemeClasses.button), .pseudoClass("disabled")])) {
                        .opacity(0.45).cursor(.notAllowed)
                    }
                    .rule(
                        .compound([.class(ThemeClasses.button), .pseudoClass("disabled"), .pseudoClass("hover")])
                    ) {
                        .opacity(0.45).borderColor(.var(ThemeVars.rule))
                    }
                    .rule(.class(StudioClasses.buttons)) {
                        flexWrapRow(gapBlock: ThemeVars.space2, gapInline: ThemeVars.space2)
                        CSSRuleItem.alignItems(.center).marginBlock(.var(ThemeVars.space4), .var(ThemeVars.space6))
                    }
                    .rule(.class(StudioClasses.shots)) { .marginBlock(.var(ThemeVars.space2), .var(ThemeVars.space6)) }
                    .rule(
                        .class(StudioClasses.shots) >> .element("img"),
                        .class(StudioClasses.shots) >> .element("video")
                    ) {
                        .display(.block)
                            .height(.rem(20))
                            .width(.auto)
                            .maxWidth(.none)
                            .borderRadius(.px(12))
                            .border(.px(1), .solid, .var(ThemeVars.rule))
                            .supports(.supportsCornerShape(.squircle)) {
                                .cornerShape(.squircle)
                                    .borderRadius(.px(15))
                            }
                    }
                    .rule(.class(ThemeClasses.railTrack)) {
                        .custom("--rail-gap", "var(--space-3)")
                            .display(.flex)
                            .alignItems(.center)
                            .gap(.var(ThemeVars.space3))
                            .padding(.zero)
                            .margin(.zero)
                            .custom("list-style-type", "\"\"")
                            .child(.element("li")) {
                                .flexNone().scrollSnapAlign(.start)
                            }
                    }
                    .rule(.class(StudioClasses.people)) {
                        .display(.grid)
                            .gridTemplateColumns(.repeatAutoFill(.rem(14), .fr(1)))
                            .gap(.var(ThemeVars.space4), .var(ThemeVars.space5))
                    }
                    .rule(.class(StudioClasses.person)) {
                        ThemeStyleSheet.squircleRowHighlight
                        CSSRuleItem.display(.flex)
                            .gap(.var(ThemeVars.space3))
                            .alignItems(.center)
                            .textDecoration(.none)
                            .minSize(.block, .px(44))
                            .media(.raw("(hover:hover) and (pointer:fine)")) {
                                .padding(.rem(0.4), .rem(0.55)).margin(.rem(-0.4), .rem(-0.55))
                            }
                            .descendant(.element("img")) {
                                .width(.rem(2.5)).height(.rem(2.5)).borderRadius(.percent(50))
                            }
                    }
                    .rule(.class(StudioClasses.footnotes)) {
                        CSSRuleItem.margin(.blockStart, .var(ThemeVars.space7))
                        topHairlineRule(pad: ThemeVars.space3)
                    }
                    .rule(.class(StudioClasses.studioFooter)) {
                        topHairlineRule(pad: ThemeVars.space4)
                        CSSRuleItem.display(.grid)
                            .gridTemplateColumns(.minmax(.zero, .fr(1)))
                            .gap(.var(ThemeVars.space3))
                            .margin(.blockStart, .var(ThemeVars.space7))
                            .fontSize(.rem(0.8125))
                            .color(.var(ThemeVars.muted))
                            .descendant(.element("a")) {
                                .textDecoration(.none)
                                    .transition("color", .ms(140), .ease)
                                    .hover { .color(.var(ThemeVars.fg)) }
                            }
                    }
                    .rule(.class(StudioClasses.footnotes) + .class(StudioClasses.studioFooter)) {
                        .margin(.blockStart, .var(ThemeVars.space4))
                    }
                    .rule(.class(StudioClasses.footerLinks), .class(StudioClasses.footerMeta)) {
                        flexWrapRow(gapBlock: ThemeVars.space2, gapInline: ThemeVars.space4)
                        CSSRuleItem.alignItems(.center)
                    }
                    .rule(.class(StudioClasses.footerLinks) > .element("a").lastChild) {
                        .media(.screen && .minWidth(.rem(40.01))) { .margin(.inlineStart, .auto) }
                    }
                    .rule(.class(StudioClasses.footerMeta)) {
                        .justifyContent(.spaceBetween)
                    }
                    .rule(.class(StudioClasses.privacyBig)) { displayHeading(lineHeight: 1.1, weight: .medium) }
                    .rule(.class(StudioClasses.privacyDl)) {
                        .gridTemplateColumns(.length(.rem(7.5)), .length(.fr(1)))
                            .gap(.var(ThemeVars.space3), .var(ThemeVars.space5))
                            .margin(.blockStart, .var(ThemeVars.space6))
                            .descendant(.element("dt")) { .color(.var(ThemeVars.muted)) }
                    }
                    .rule(.class(StudioClasses.sym), preserved: true) {
                        .display(.inlineBlock)
                            .height(.em(0.76))
                            .width(.auto)
                            .verticalAlign(.em(-0.06))
                            .margin(.inlineStart, .em(0.22))
                            .flexNone()
                    }
                    .rule(.class(StudioClasses.visuallyHidden)) {
                        .position(.absolute)
                            .width(.px(1))
                            .height(.px(1))
                            .padding(.zero)
                            .margin(.px(-1))
                            .overflow(.hidden)
                            .clipPath(.inset(.percent(50)))
                            .whiteSpace(.nowrap)
                            .borderNone()
                    }
                }
        }
    }
}
