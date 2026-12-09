internal import Esperluette

enum StudioTouchStyles {
    private static var touchQuery: CSSMediaQuery { .screen && .pointerCoarse || (.screen && .maxWidth(.rem(40))) }
    private static var narrowHeadQuery: CSSMediaQuery { .screen && .maxWidth(.rem(32)) }

    private static var touchInlineLink: CSSRuleItem {
        CSSRuleItem.display(.inlineFlex)
            .alignItems(.center)
            .minSize(.block, .px(44))
            .margin(.block, .px(-10))
    }

    static var sheet: AemiCSS.StyleSheet {
        AemiCSS.StyleSheet {
            .layer(.touch) {
                .media(touchQuery) {
                    .rule(.class(ThemeClasses.page)) { .paddingBlock(.var(ThemeVars.space5), .var(ThemeVars.space7)) }
                        .rule(.class(ThemeClasses.masthead)) {
                            .alignItems(.center)
                                .flexWrap(.wrap)
                                .gap(.column, .var(ThemeVars.space3))
                                .gap(.row, .rem(0.25))
                        }
                        .rule(.class(StudioClasses.wordmark)) { touchInlineLink }
                        .rule(.element("nav")) {
                            .gap(.zero)
                                .flexWrap(.wrap)
                                .margin(.inline, .rem(-0.45))
                                .descendant(.element("a")) {
                                    touchInlineLink
                                    CSSRuleItem.justifyContent(.center)
                                        .minSize(.inline, .px(44))
                                        .padding(.inline, .rem(0.45))
                                        .whiteSpace(.nowrap)
                                }
                        }
                        .rule(.class(StudioClasses.appRow)) {
                            .minSize(.block, .px(44))
                                .gridTemplateColumns(.length(.rem(2.75)), .minmax(.zero, .fr(1)), .length(.auto))
                                .gap(.column, .var(ThemeVars.space3))
                                .padding(.block, .rem(0.7))
                                .descendant(.element("img")) { .width(.rem(2.75)).height(.rem(2.75)) }
                        }
                        .rule(.class(StudioClasses.appTitle).after) {
                            .content(.string(""))
                                .position(.absolute)
                                .inset(.zero)
                        }
                        .rule(.class(StudioClasses.appStatus)) {
                            touchInlineLink
                            CSSRuleItem.padding(.inline, .rem(0.45))
                                .margin(.inlineEnd, .rem(-0.45))
                        }
                        .rule(
                            .class(StudioClasses.shots) >> .element("img"),
                            .class(StudioClasses.shots) >> .element("video")
                        ) {
                            .height(.rem(15))
                        }
                        .rule(.class(StudioClasses.studioFooter)) {
                            .gap(.zero, .var(ThemeVars.space3))
                                .descendant(.element("a")) {
                                    touchInlineLink
                                    CSSRuleItem.minSize(.inline, .px(44))
                                }
                        }
                        .rule(.class(StudioClasses.privacyDl)) {
                            .gridTemplateColumns(.length(.fr(1)))
                                .gap(.row, .rem(0.25))
                        }
                }
                .media(narrowHeadQuery) {
                    .rule(.class(StudioClasses.appHead)) {
                        StudioTheme.appHeadGrid(iconRem: 4.5, gapVar: ThemeVars.space4)
                    }
                }
            }
        }
    }
}
