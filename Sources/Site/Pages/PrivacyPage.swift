internal import Esperluette

struct PrivacyPage: Page {
    static let routePath = "/privacy"
    let locale: LocaleIdentifier

    var metadata: PageMetadata {
        let isFR = locale.languageCode == "fr"
        let lang = isFR ? "fr" : "en"
        return PageMetadata(
            title: isFR ? "Confidentialité · Aemi Studio" : "Privacy · Aemi Studio",
            description: isFR
                ? "Nos apps ne stockent, ne vendent ni ne partagent aucune donnée."
                : "Our apps don’t store, sell or share any of our users’ data.",
            openGraphImage: "https://aemi.studio/assets/og/privacy-\(lang).png"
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
