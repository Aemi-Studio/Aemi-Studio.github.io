internal import Esperluette

enum StudioTouchStyles {
    private static let touchQuery = CSSMediaQuery.screen && .pointerCoarse || (.screen && .maxWidth(.rem(40)))
    private static let narrowHeadQuery = CSSMediaQuery.screen && .maxWidth(.rem(32))

    static let sheet = AemiCSS.StyleSheet {
        .layer(.touch) {
            .media(touchQuery) {
                .rule(.class(ThemeClasses.page)) { .paddingBlock(.var(ThemeVars.space5), .var(ThemeVars.space7)) }
                    .rule(.class(ThemeClasses.masthead)) {
                        .alignItems(.center)
                            .flexWrap(.wrap)
                            .columnGap(.var(ThemeVars.space3))
                            .rowGap(.rem(0.25))
                    }
                    .rule(.class(StudioClasses.wordmark)) {
                        .display(.inlineFlex)
                            .alignItems(.center)
                            .minBlockSize(.px(44))
                            .marginBlock(.px(-10))
                    }
                    .rule(.element("nav")) {
                        .gap(.zero)
                            .flexWrap(.wrap)
                            .marginInline(.rem(-0.45))
                            .descendant(.element("a")) {
                                .display(.inlineFlex)
                                    .alignItems(.center)
                                    .justifyContent(.center)
                                    .minBlockSize(.px(44))
                                    .minInlineSize(.px(44))
                                    .paddingInline(.rem(0.45))
                                    .marginBlock(.px(-10))
                                    .whiteSpace(.nowrap)
                            }
                    }
                    .rule(.class(StudioClasses.appRow)) {
                        .minBlockSize(.px(44))
                            .gridTemplateColumns(.length(.rem(2.75)), .minmax(.zero, .fr(1)), .length(.auto))
                            .columnGap(.var(ThemeVars.space3))
                            .paddingBlock(.rem(0.7))
                            .descendant(.element("img")) { .width(.rem(2.75)).height(.rem(2.75)) }
                    }
                    .rule(.class(StudioClasses.appTitle).after) {
                        .content(.string(""))
                            .position(.absolute)
                            .inset(.zero)
                    }
                    .rule(.class(StudioClasses.appStatus)) {
                        .display(.inlineFlex)
                            .alignItems(.center)
                            .minBlockSize(.px(44))
                            .paddingInline(.rem(0.45))
                            .marginBlock(.px(-10))
                            .marginInlineEnd(.rem(-0.45))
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
                                .display(.inlineFlex)
                                    .alignItems(.center)
                                    .minBlockSize(.px(44))
                                    .minInlineSize(.px(44))
                                    .marginBlock(.px(-10))
                            }
                    }
                    .rule(.class(StudioClasses.privacyDl)) {
                        .gridTemplateColumns(.length(.fr(1)))
                            .rowGap(.rem(0.25))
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
