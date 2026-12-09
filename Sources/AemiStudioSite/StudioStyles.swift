internal import Esperluette
internal import EsperluetteTheme

/// Site-specific CSS tokens & rules extending `EsperluetteTheme` cleanly via `CSSLayer.overrides`.
enum StudioStyles {
    static let wordmark = StyleToken("wordmark")
    static let wordmarkA = StyleToken("wm-a")
    static let wordmarkB = StyleToken("wm-b")
    static let lede = StyleToken("lede")
    static let appRow = StyleToken("app-row")
    static let appTitle = StyleToken("app-title")
    static let appDesc = StyleToken("app-desc")
    static let appStatus = StyleToken("app-status")
    static let appHead = StyleToken("app-head")
    static let appTitleRow = StyleToken("app-title-row")
    static let appBadge = StyleToken("app-badge")
    static let appPartner = StyleToken("app-partner")
    static let buttons = StyleToken("buttons")
    static let shots = StyleToken("shots")
    static let people = StyleToken("people")
    static let person = StyleToken("person")
    static let personRole = StyleToken("person-role")
    static let sectionNote = StyleToken("section-note")
    static let footnotes = StyleToken("footnotes")
    static let footer = StyleToken("studio-footer")
    static let privacyBig = StyleToken("privacy-big")
    static let privacyDL = StyleToken("privacy-dl")
    static let sym = StyleToken("sym", preserveName: true)
    static let visuallyHidden = StyleToken("visually-hidden")

    static var rules: [CSSRule] {
        var list = ThemeTokens.baseStyleSheet.rules
        list.append(contentsOf: fontFaces)
        list.append(contentsOf: componentRules)
        return list
    }

    private static var fontFaces: [CSSRule] {
        [
            .atRule(
                header: "@font-face",
                body: #"font-family:"SF Pro Web";src:url("/assets/fonts/SFPro.woff2") format("woff2");font-weight:1 1000;font-style:normal;font-display:swap"#
            ),
            .atRule(
                header: "@font-face",
                body: #"font-family:"SF Pro Web";src:url("/assets/fonts/SFPro-Italic.woff2") format("woff2");font-weight:1 1000;font-style:italic;font-display:swap"#
            ),
            .atRule(
                header: "@font-face",
                body: #"font-family:"Inter Web";src:url("/assets/fonts/InterVariable.woff2") format("woff2");font-weight:100 900;font-style:normal;font-display:swap"#
            ),
            .atRule(
                header: "@font-face",
                body: #"font-family:"Inter Display Web";src:url("/assets/fonts/InterDisplay-Bold.woff2") format("woff2");font-weight:700;font-style:normal;font-display:swap"#
            ),
            .atRule(
                header: "@font-face",
                body: #"font-family:"Inter Display Web";src:url("/assets/fonts/InterDisplay-ExtraLight.woff2") format("woff2");font-weight:200;font-style:normal;font-display:swap"#
            )
        ]
    }

    private static var componentRules: [CSSRule] {
        [
            .selector(layer: .base, selector: "a", declarations: decl("color:inherit")),
            .selector(layer: .base, selector: "nav", declarations: decl("display:flex;gap:var(--space-3);font-size:0.8125rem;color:var(--muted)")),
            .selector(layer: .base, selector: "nav a", declarations: decl("text-decoration:none")),
            .selector(layer: .base, selector: "section + section", declarations: decl("margin-block-start:var(--space-6)")),
            .selector(layer: .base, selector: "section > h2", declarations: decl("font-size:0.9375rem;font-weight:400;color:var(--muted);padding-block:0.3rem")),
            .selector(layer: .base, selector: "ul[role=list]", declarations: decl("list-style:none;padding:0;margin:0")),
            .styled(layer: .overrides, token: wordmark, declarations: decl("font-family:var(--font-display);font-size:1.5rem;line-height:0.9;letter-spacing:-0.04em;text-decoration:none;white-space:nowrap")),
            .styled(layer: .overrides, token: wordmarkA, declarations: decl("font-weight:700")),
            .styled(layer: .overrides, token: wordmarkB, declarations: decl("font-weight:200;letter-spacing:-0.03em")),
            .styled(layer: .overrides, token: lede, declarations: decl("color:var(--muted);max-width:34em;margin-block-end:var(--space-6)")),
            .styled(layer: .overrides, token: appRow, declarations: decl("position:relative;display:grid;grid-template-columns:3.25rem 1fr auto;column-gap:var(--space-4);align-items:center;padding-block:0.65rem")),
            .styled(layer: .overrides, token: appRow, suffix: " + .\(appRow.name)", declarations: decl("border-block-start:1px solid var(--rule)")),
            .styled(layer: .overrides, token: appRow, suffix: " img", declarations: decl("width:3.25rem;height:3.25rem;filter:drop-shadow(0 0 0.5px rgb(0 0 0/0.22)) drop-shadow(0 1px 2px rgb(0 0 0/0.08))")),
            .styled(layer: .overrides, token: appTitle, declarations: decl("display:block;font-weight:500;text-decoration:none")),
            .styled(layer: .overrides, token: appDesc, declarations: decl("display:block;color:var(--muted);font-size:0.8125rem")),
            .styled(layer: .overrides, token: appStatus, declarations: decl("position:relative;z-index:1;font-size:0.8125rem;color:var(--fg);white-space:nowrap;text-decoration:none")),
            .styled(layer: .overrides, token: appHead, declarations: decl("display:grid;grid-template-columns:6rem 1fr;gap:var(--space-5);align-items:center")),
            .styled(layer: .overrides, token: appHead, suffix: " img", declarations: decl("width:6rem;height:6rem;filter:drop-shadow(0 0 0.5px rgb(0 0 0/0.22)) drop-shadow(0 2px 6px rgb(0 0 0/0.1))")),
            .styled(layer: .overrides, token: appHead, suffix: " h1", declarations: decl("font-family:var(--font-display);font-size:clamp(1.75rem,1.2rem + 2.4vw,2.75rem);letter-spacing:-0.025em;line-height:1")),
            .styled(layer: .overrides, token: appTitleRow, declarations: decl("display:flex;flex-wrap:wrap;align-items:baseline;gap:var(--space-2) var(--space-3)")),
            .styled(layer: .overrides, token: appBadge, declarations: decl("font-size:0.75rem;font-weight:500;color:var(--muted);border:1px solid var(--rule);border-radius:999px;padding:0.15rem 0.6rem;transform:translateY(-0.18em)")),
            .styled(layer: .overrides, token: appPartner, declarations: decl("margin-block-start:var(--space-2);font-size:0.8125rem;color:var(--muted)")),
            .styled(layer: .overrides, token: buttons, declarations: decl("display:flex;flex-wrap:wrap;align-items:center;gap:var(--space-2);margin-block:var(--space-4) var(--space-6)")),
            .styled(layer: .overrides, token: shots, declarations: decl("display:flex;gap:var(--space-3);overflow-x:auto;padding-block:var(--space-5) var(--space-3);scrollbar-width:none")),
            .styled(layer: .overrides, token: shots, suffix: " img", declarations: decl("width:9rem;height:auto;border-radius:12px;border:1px solid var(--rule);flex:none")),
            .styled(layer: .overrides, token: people, declarations: decl("display:grid;grid-template-columns:repeat(auto-fill,minmax(14rem,1fr));gap:var(--space-4) var(--space-5)")),
            .styled(layer: .overrides, token: person, declarations: decl("display:flex;gap:var(--space-3);align-items:center;text-decoration:none;min-block-size:44px")),
            .styled(layer: .overrides, token: person, suffix: " img", declarations: decl("width:2.5rem;height:2.5rem;border-radius:50%")),
            .styled(layer: .overrides, token: personRole, declarations: decl("display:block;color:var(--muted);font-size:0.8125rem")),
            .styled(layer: .overrides, token: sectionNote, declarations: decl("font-size:0.8125rem;color:var(--muted);margin-block-start:var(--space-3)")),
            .styled(layer: .overrides, token: footnotes, declarations: decl("margin-block-start:var(--space-7);padding-block-start:var(--space-3);border-block-start:1px solid var(--rule);font-size:0.8125rem;color:var(--muted)")),
            .styled(layer: .overrides, token: footer, declarations: decl("margin-block-start:var(--space-7);display:flex;flex-wrap:wrap;gap:var(--space-2) var(--space-4);font-size:0.8125rem;color:var(--muted)")),
            .styled(layer: .overrides, token: footer, suffix: " a", declarations: decl("text-decoration:none")),
            .styled(layer: .overrides, token: privacyBig, declarations: decl("font-family:var(--font-display);font-size:clamp(1.75rem,1.2rem + 2.4vw,2.75rem);letter-spacing:-0.025em;line-height:1.1;font-weight:500")),
            .styled(layer: .overrides, token: privacyDL, declarations: decl("display:grid;grid-template-columns:7.5rem 1fr;gap:var(--space-3) var(--space-5);margin-block-start:var(--space-6)")),
            .styled(layer: .overrides, token: privacyDL, suffix: " dt", declarations: decl("color:var(--muted)")),
            .selector(layer: .overrides, selector: ".sym", declarations: decl("display:inline-block;height:0.76em;width:auto;vertical-align:-0.06em;margin-inline-start:0.25em;flex:none")),
            .styled(layer: .overrides, token: appHead, suffix: " + p", declarations: decl("margin-block-start:var(--space-5)")),
            .styled(layer: .overrides, token: visuallyHidden, declarations: decl("position:absolute;width:1px;height:1px;padding:0;margin:-1px;overflow:hidden;clip-path:inset(50%);white-space:nowrap;border:0")),
            .styled(layer: .touch, token: ThemeTokens.masthead, condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("flex-wrap:wrap;row-gap:var(--space-2)")),
            .selector(layer: .touch, selector: "nav", condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("flex-wrap:wrap;row-gap:0")),
            .selector(layer: .touch, selector: "nav a", condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("min-block-size:44px;display:inline-flex;align-items:center")),
            .styled(layer: .touch, token: appRow, condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("min-block-size:44px;grid-template-columns:2.75rem minmax(0,1fr) auto;column-gap:var(--space-3)")),
            .styled(layer: .touch, token: appRow, suffix: " img", condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("width:2.75rem;height:2.75rem")),
            .styled(layer: .touch, token: appTitle, suffix: "::after", condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("content:\"\";position:absolute;inset:0")),
            .styled(layer: .touch, token: appStatus, condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("min-block-size:44px;display:inline-flex;align-items:center")),
            .styled(layer: .touch, token: appHead, condition: .media("(max-width: 32rem)"), declarations: decl("grid-template-columns:4.5rem 1fr;gap:var(--space-4)")),
            .styled(layer: .touch, token: appHead, suffix: " img", condition: .media("(max-width: 32rem)"), declarations: decl("width:4.5rem;height:4.5rem")),
            .styled(layer: .touch, token: footer, suffix: " a", condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("min-block-size:44px;display:inline-flex;align-items:center")),
            .styled(layer: .touch, token: privacyDL, condition: .media("(pointer: coarse), (max-width: 40rem)"), declarations: decl("grid-template-columns:1fr"))
        ]
    }

    private static func decl(_ raw: String) -> [CSSDeclaration] {
        var out: [CSSDeclaration] = []
        for part in raw.split(separator: ";") {
            guard let colon = part.firstIndex(of: ":") else { continue }
            out.append(CSSDeclaration(String(part[..<colon]), String(part[part.index(after: colon)...])))
        }
        return out
    }
}
