internal import Esperluette

enum StudioCatalogClasses: String {
    case ossServices = "oss-services"
    case ossService = "oss-service"
    case ossServiceTop = "oss-service-top"
    case ossServiceTitle = "oss-service-title"
    case ossServiceDesc = "oss-service-desc"
    case ossBadge = "oss-badge"
    case ossList = "oss-list"
    case ossRow = "oss-row"
    case ossName = "oss-name"
    case ossDesc = "oss-desc"
    case ossStars = "oss-stars"
    case ossLang = "oss-lang"
    case ossDot = "oss-dot"

    var css: CSSClass { CSSClass(rawValue) }
}

/// P1 open-source catalog page styles (`/open-source` & `/fr/open-source`) in AemiCSS v3 statement DSL.
enum StudioCatalogStyles {
    private static var fineHoverQuery: CSSMediaQuery { .raw("(hover:hover) and (pointer:fine)") }
    private static var narrowQuery: CSSMediaQuery { .screen && .maxWidth(40.rem) }

    static var sheet: AemiCSS.StyleSheet { servicesSheet + listSheet }

    private static var servicesSheet: AemiCSS.StyleSheet {
        StyleSheet {
            Layer(.overrides) {
                Rule(StudioCatalogClasses.ossServices.css) {
                    display(.grid)
                    gridTemplateColumns(.minmax(.zero, 1.fr), .minmax(.zero, 1.fr))
                    gap(ThemeVars.space3)
                    margin(.blockStart, -0.75.rem)
                    margin(.blockEnd, 1.75.rem)
                    Media(narrowQuery) { gridTemplateColumns(.minmax(.zero, 1.fr)) }
                }
                Rule(StudioCatalogClasses.ossService.css) {
                    display(.flex)
                    flexDirection(.column)
                    gap(0.35.rem)
                    padding(0.95.rem, 1.rem)
                    borderRadius(11.px)
                    border(1.px, .solid, ThemeVars.rule)
                    background(ThemeVars.surface)
                    textDecoration(.none)
                    transition("border-color", 140.ms, .ease)
                    Supports(.supportsCornerShape(.squircle)) {
                        cornerShape(.squircle)
                        borderRadius(14.px)
                    }
                    Media(fineHoverQuery) {
                        Hover { borderColor(ThemeVars.faint) }
                    }
                }
                Rule(StudioCatalogClasses.ossServiceTop.css) {
                    display(.flex)
                    justifyContent(.spaceBetween)
                    alignItems(.center)
                    fontSize(0.78.rem)
                    color(ThemeVars.muted)
                }
                Rule(StudioCatalogClasses.ossServiceTitle.css) {
                    display(.inlineFlex)
                    alignItems(.baseline)
                    fontFamily(ThemeVars.fontDisplay)
                    fontSize(1.05.rem)
                    fontWeight(.medium)
                    letterSpacing(-0.015.em)
                    color(ThemeVars.fg)
                }
                Rule(StudioCatalogClasses.ossServiceDesc.css) {
                    margin(.zero)
                    fontSize(0.8125.rem)
                    lineHeight(.unitless(1.45))
                    color(ThemeVars.muted)
                }
                Rule(StudioCatalogClasses.ossBadge.css, StudioCatalogClasses.ossLang.css) {
                    display(.inlineFlex)
                    alignItems(.center)
                    height(21.px)
                    borderRadius(999.px)
                    border(1.px, .solid, ThemeVars.rule)
                    background(ThemeVars.bg)
                    fontSize(11.5.px)
                    fontWeight(.medium)
                    lineHeight(.unitless(1))
                    color(ThemeVars.muted)
                    whiteSpace(.nowrap)
                }
                Rule(StudioCatalogClasses.ossBadge.css) {
                    padding(.inline, 8.5.px)
                    letterSpacing(ThemeVars.trackSmall)
                }
            }
        }
    }

    private static var listSheet: AemiCSS.StyleSheet {
        StyleSheet {
            Layer(.overrides) {
                Rule(StudioCatalogClasses.ossList.css) {
                    custom("list-style-type", "\"\"")
                    margin(.zero)
                    padding(.zero)
                    display(.grid)
                    gridTemplateColumns(.minmax(.zero, 1.fr))
                    gap(0.15.rem)
                    Media(narrowQuery) { gap(.zero) }
                }
                Rule(StudioCatalogClasses.ossRow.css) {
                    ThemeStyleSheet.squircleRowHighlight
                    position(.relative)
                    display(.grid)
                    gridTemplateColumns(
                        .length(7.5.rem + ThemeVars.space5 - ThemeVars.space3),
                        .minmax(.zero, 1.fr),
                        .length(.auto),
                        .length(.auto)
                    )
                    alignItems(.baseline)
                    gap(.column, ThemeVars.space3)
                    padding(0.42.rem, 0.55.rem)
                    margin(.inline, -0.55.rem)
                    textDecoration(.none)
                    Media(narrowQuery) {
                        gridTemplateColumns(.minmax(.zero, 1.fr), .length(.auto))
                        gap(.row, 0.15.rem)
                        padding(.block, 0.6.rem)
                        padding(.inline, .zero)
                        margin(.inline, .zero)
                        Media(fineHoverQuery) {
                            padding(.inline, 0.55.rem)
                            margin(.inline, -0.55.rem)
                        }
                    }
                    Descendant(StudioCatalogClasses.ossName.css) {
                        fontSize(0.95.rem)
                        fontWeight(.medium)
                        color(ThemeVars.fg)
                        overflow(.hidden)
                        textOverflow(.ellipsis)
                        whiteSpace(.nowrap)
                    }
                    Descendant(StudioCatalogClasses.ossDesc.css) {
                        minWidth(.zero)
                        fontSize(0.84.rem)
                        color(ThemeVars.muted)
                        overflow(.hidden)
                        textOverflow(.ellipsis)
                        whiteSpace(.nowrap)
                        Media(narrowQuery) {
                            gridColumn(.span(2))
                            whiteSpace(.normal)
                            overflow(.visible)
                        }
                    }
                    Descendant(StudioCatalogClasses.ossStars.css) {
                        justifySelf(.end)
                        fontSize(0.78.rem)
                        color(ThemeVars.muted)
                        fontVariantNumeric(.tabularNums)
                        whiteSpace(.nowrap)
                    }
                    Descendant(StudioCatalogClasses.ossLang.css) {
                        alignSelf(.center)
                        padding(.inlineStart, 7.px)
                        padding(.inlineEnd, 9.5.px)
                        gap(5.px)
                        Media(narrowQuery) { display(.none) }
                        Descendant(StudioCatalogClasses.ossDot.css) {
                            display(.block)
                            width(7.px)
                            height(7.px)
                            borderRadius(999.px)
                            background(.literal("#F05138"))
                            flexNone()
                        }
                    }
                }
                Media(narrowQuery) {
                    Rule(.class(StudioCatalogClasses.ossList.css) > (.element("li") + .element("li"))) {
                        position(.relative)
                        Before {
                            content(.string(""))
                            position(.absolute)
                            inset(.blockStart, 0.px)
                            inset(.inline, .zero)
                            height(1.px)
                            borderRadius(.zero)
                            background(ThemeVars.rule)
                            pointerEvents(.none)
                            transition("opacity", 140.ms, .ease)
                            Media(.raw("(prefers-reduced-motion:reduce)")) { transitionNone() }
                        }
                    }
                    Media(fineHoverQuery) {
                        Rule(
                            .list([
                                .class(StudioCatalogClasses.ossList.css) > .element("li").hover.before,
                                .class(StudioCatalogClasses.ossList.css)
                                    > (.element("li").hover + .element("li").before)
                            ])
                        ) { opacity(0) }
                    }
                }
            }
        }
    }
}
