internal import Esperluette

enum StudioTouchStyles {
    private static var coarseQuery: CSSMediaQuery { .screen && .pointerCoarse }
    private static var narrowQuery: CSSMediaQuery { .screen && .maxWidth(.rem(40)) }
    private static var touchQuery: CSSMediaQuery { coarseQuery || narrowQuery }

    private static var touchInlineLink: CSSRuleItem {
        CSSRuleItem.display(.inlineFlex)
            .alignItems(.center)
            .minSize(.block, .px(44))
            .margin(.block, .px(-10))
    }

    static var sheet: AemiCSS.StyleSheet {
        AemiCSS.StyleSheet {
            .layer(.touch) {
                // Responsive stacking for narrow viewports and touch screens (preserving fine-pointer hover pills).
                .media(touchQuery) {
                    .rule(.class(ThemeClasses.page)) { .paddingBlock(.zero, .var(ThemeVars.space7)) }
                        .rule(.class(ProgressiveBlur.mastheadInner)) {
                            .alignItems(.center)
                                .flexWrap(.wrap)
                                .gap(.column, .var(ThemeVars.space3))
                                .gap(.row, .rem(0.25))
                        }
                        .rule(.element("nav")) { .flexWrap(.wrap) }
                        .rule(.class(StudioClasses.appRow)) {
                            .gridTemplateColumns(.length(.rem(2.75)), .minmax(.zero, .fr(1)), .length(.auto))
                                .gap(.column, .var(ThemeVars.space3))
                                .padding(.block, .rem(0.7))
                                .descendant(.element("img")) { .width(.rem(2.75)).height(.rem(2.75)) }
                        }
                        .rule(
                            .class(StudioClasses.shots) >> .element("img"),
                            .class(StudioClasses.shots) >> .element("video")
                        ) {
                            .height(.rem(15))
                        }
                        .rule(.class(StudioClasses.studioFooter)) {
                            .display(.grid)
                                .gridTemplateColumns(.minmax(.zero, .fr(1)))
                                .padding(.blockStart, .var(ThemeVars.space3))
                                .gap(.var(ThemeVars.space3))
                        }
                        .rule(.class(StudioClasses.footerLinks)) {
                            .gap(.rem(0.35), .var(ThemeVars.space4))
                        }
                        .rule(.class(StudioClasses.footerMeta)) {
                            StudioTheme.topHairlineRule(pad: ThemeVars.space3)
                            CSSRuleItem.justifyContent(.spaceBetween)
                                .alignItems(.center)
                                .gap(.var(ThemeVars.space3))
                        }
                        .rule(.class(StudioClasses.privacyDl)) {
                            .gridTemplateColumns(.length(.fr(1)))
                                .gap(.row, .rem(0.25))
                        }
                }
                // 44px fat-finger tap targets ONLY on true coarse-pointer touch screens.
                .media(coarseQuery) {
                    .rule(.class(StudioClasses.wordmark)) { touchInlineLink }
                        .rule(.element("nav")) {
                            .gap(.zero)
                                .margin(.inline, .rem(-0.45))
                                .descendant(.element("a")) {
                                    touchInlineLink
                                    CSSRuleItem.justifyContent(.center)
                                        .minSize(.inline, .px(44))
                                        .padding(.inline, .rem(0.45))
                                        .whiteSpace(.nowrap)
                                }
                        }
                        .rule(.class(StudioClasses.appRow)) { .minSize(.block, .px(44)) }
                        .rule(.compound([.element("a"), .class(StudioClasses.appStatus)])) {
                            touchInlineLink
                            CSSRuleItem.padding(.inline, .rem(0.45))
                                .margin(.inlineEnd, .rem(-0.45))
                        }
                        .rule(.class(StudioClasses.studioFooter)) {
                            .padding(.blockStart, .var(ThemeVars.space1))
                                .gap(.var(ThemeVars.space1))
                        }
                        .rule(.class(StudioClasses.footerLinks)) {
                            .margin(.inline, .rem(-0.35))
                                .descendant(.element("a")) {
                                    touchInlineLink
                                    CSSRuleItem.padding(.inline, .rem(0.35))
                                }
                        }
                        .rule(.class(StudioClasses.footerMeta) >> .element("a")) { touchInlineLink }
                }

                .media(.screen && .maxWidth(.rem(34))) {
                    .rule(.class(StudioClasses.appHead)) {
                        StudioTheme.appHeadGrid(iconRem: 4.25, gapVar: ThemeVars.space4)
                    }
                    .rule(.class(StudioClasses.buttons)) {
                        .flexDirection(.column)
                            .alignItems(.stretch)
                            .descendant(.class(ThemeClasses.button)) {
                                .justifyContent(.center).width(.percent(100))
                            }
                    }
                }
            }
        }
    }
}
