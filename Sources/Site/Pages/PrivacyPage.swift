internal import Esperluette

struct PrivacyPage: Page {
    static let routePath = "/privacy"
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        PageMetadata(
            title: L10n.string(.metaPrivacyTitle, locale: locale),
            description: L10n.string(.studioPrivacyStatement, locale: locale),
            openGraphImage: "https://aemi.studio/assets/og/privacy-\(locale.languageCode).png"
        )
    }

    var body: some View {
        let isFR = locale.languageCode == "fr"
        SiteShell {
            StudioHeader(alternatePath: isFR ? "/privacy" : "/fr/privacy")
        } content: {
            HTMLFlow.h1(classes: .class(StudioClasses.privacyBig)) { Text(.studioPrivacyStatement) }
            HTMLFlow.dl(classes: .class(StudioClasses.privacyDl)) {
                HTMLDescriptionItems.dt { Text(.privacyAppliesLabel) }
                HTMLDescriptionItems.dd { Text(.privacyAppliesValue) }
                HTMLDescriptionItems.dt { Text(.privacySiteLabel) }
                HTMLDescriptionItems.dd { Text(.privacySiteValue) }
                HTMLDescriptionItems.dt { Text(.privacyQuestionsLabel) }
                HTMLDescriptionItems.dd {
                    HTMLFlow.a(href: "mailto:public@aemi.studio") { "public@aemi.studio" }
                }
            }
            StudioFooter()
        }
    }
}
