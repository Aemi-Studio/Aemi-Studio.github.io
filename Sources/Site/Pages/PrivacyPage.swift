internal import Esperluette

@Page("/privacy")
struct PrivacyPage {
    @Environment(\.localeIdentifier) private var locale

    var metadata: PageMetadata {
        PageMetadata(
            title: L10n.string(.metaPrivacyTitle, locale: locale),
            description: L10n.string(.studioPrivacyStatement, locale: locale),
            openGraphImage: "https://aemi.studio/assets/og/privacy-\(locale.languageCode).png"
        )
    }

    var body: some View {
        SiteShell {
            StudioHeader()
        } content: {
            h1 { Text(.studioPrivacyStatement) }.class(StudioClasses.privacyBig)
            dl {
                dt { Text(.privacyAppliesLabel) }
                dd { Text(.privacyAppliesValue) }
                dt { Text(.privacySiteLabel) }
                dd { Text(.privacySiteValue) }
                dt { Text(.privacyQuestionsLabel) }
                dd { a("public@aemi.studio", href: "mailto:public@aemi.studio") }
            }
            .class(StudioClasses.privacyDl)
            StudioFooter()
        }
    }
}
