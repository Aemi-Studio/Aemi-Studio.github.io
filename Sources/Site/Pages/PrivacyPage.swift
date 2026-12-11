internal import Esperluette

@Page("/privacy")
struct PrivacyPage {
    @Environment(\.localeIdentifier) private var locale

    var metadata: PageMetadata {
        PageMetadata(
            title: .metaPrivacyTitle,
            description: .studioPrivacyStatement,
            openGraphImage: StudioURLs.openGraphImage("privacy", locale: locale)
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
