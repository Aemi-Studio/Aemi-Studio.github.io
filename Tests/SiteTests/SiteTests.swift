import AemiCSS
import AemiCSSLinter
import Esperluette
import Testing

@testable import Site

@Suite("Aemi Studio Site Verification")
struct SiteTests {
    @Test("Studio stylesheet passes AemiCSSLinter and W3CCSSValidator")
    func stylesheetValidates() {
        let flat = StudioTheme.styleSheet.flattened()
        let lintErrors = AemiCSSLinter.lint(flat).filter { $0.severity == .error }
        #expect(lintErrors.isEmpty, "Linter errors: \(lintErrors)")
        let css = CSSSerializer.serialize(flat)
        let w3cErrors = W3CCSSValidator.validate(css)
        #expect(w3cErrors.isEmpty, "W3C CSS errors: \(w3cErrors)")
    }

    @Test("Studio catalog decodes apps and lab projects")
    func catalogDecodes() {
        #expect(!StudioCatalog.projects.isEmpty)
        #expect(!StudioCatalog.apps.isEmpty)
        #expect(!StudioCatalog.lab.isEmpty)
        #expect(StudioCatalog.projects.contains { $0.slug == "nad" })
    }
}
