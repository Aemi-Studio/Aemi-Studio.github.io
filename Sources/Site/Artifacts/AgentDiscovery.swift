internal import Esperluette

enum StudioAgentDiscovery {
    static var config: AgentDiscoveryConfig {
        AgentDiscoveryConfig {
            $0.serverName = "aemi-studio"
            $0.serverVersion = "1.0.0"
            $0.skills = [
                AgentSkillSpec(
                    name: "browse-apps-and-lab",
                    description:
                        "Discover Aemi Studio's apps (Cami Calendar, Nad, Stations) and lab projects in English or French.",
                    markdown: """
                        ---
                        name: browse-apps-and-lab
                        description: Discover Aemi Studio's apps (Cami Calendar, Nad, Stations) and lab projects in English or French.
                        ---

                        # Browse Aemi Studio Apps and Lab

                        ## Markdown Content Negotiation

                        Send `Accept: text/markdown` to any page URL to receive its clean Markdown twin:

                        - Home: `https://aemi.studio/` (`https://aemi.studio/fr/` in French)
                        - Apps: `/cami`, `/nad`, `/stations`
                        - Lab: `/lab/pasitea`, `/lab/bilbary`

                        ## Machine-Readable Catalog & MCP

                        - Page catalog JSON: `https://aemi.studio/api/pages.json`
                        - Read-only MCP endpoint: `https://aemi.studio/mcp` (`list_pages`, `search_pages`, `read_page`)
                        """
                            + "\n"
                ),
                AgentSkillSpec(
                    name: "read-privacy-policy",
                    description: "Read Aemi Studio's privacy policy for its iPhone, iPad, and Mac apps.",
                    markdown: """
                        ---
                        name: read-privacy-policy
                        description: Read Aemi Studio's privacy policy for its iPhone, iPad, and Mac apps.
                        ---

                        # Read Aemi Studio Privacy Policy

                        Request `https://aemi.studio/privacy` (English) or `https://aemi.studio/fr/privacy` (French) with `Accept: text/markdown`, or call `read_page` with `{"path": "/privacy"}` on `https://aemi.studio/mcp`.
                        """
                            + "\n"
                )
            ]
            $0.mcpQueries = [
                "list all iPhone, iPad, and Mac apps built by Aemi Studio",
                "search Aemi Studio apps and lab experiments",
                "read details about Cami Calendar, Nad, or Stations"
            ]
            $0.apiQueries = [
                "fetch the page catalog JSON for aemi.studio",
                "check the status endpoint and OpenAPI specification of aemi.studio"
            ]
            $0.llmsQueries = [
                "get an overview of Aemi Studio's apps, open-source repos, and privacy policy",
                "find Markdown links for every English and French page on aemi.studio"
            ]
            $0.extraCatalogEntries = [
                AgentCatalogLink(
                    identifier: "urn:air:apple-docs.everest.mt:mcp",
                    displayName: "Apple Developer Documentation MCP Server",
                    mediaType: "application/vnd.mcp.server-card+json",
                    url: "https://apple-docs.everest.mt/.well-known/mcp/server-card.json",
                    representativeQueries: [
                        "search Apple developer documentation for SwiftUI, UIKit, Metal, and Foundation",
                        "look up SF Symbols, Human Interface Guidelines, and WWDC transcripts"
                    ]
                )
            ]
        }
    }
}
