# Threat Model — aemi.studio

## Inputs

| Input | Trust | Limit | Tests |
|---|---|---|---|
| Site source files (`Sources/Site/`) | Repo-controlled Swift 6.4 | Compiled with strict Swift 6 concurrency, warnings-as-errors, `AemiCSSLinter`, `W3CCSSValidator`, `WHATWGValidator`, and `SiteAuditor` | `SiteTests` |
| Static media assets (`assets/images/`, `assets/fonts/`) | Checked-in repo assets | Strict CSP `_headers`, `/assets/*` `X-Robots-Tag: noindex` & `immutable` cache headers, zero third-party origins | `SiteTests` |
| Redirect rules (`_redirects`) & catalog JSON | Repo-controlled config | Decoded into typed models, validated at build time | `SiteTests` |

## Trust boundaries

- **Static output (`dist/`) → Cloudflare Pages:** Zero client-side JavaScript beyond hashed Speculation Rules; strict CSP `_headers` with `require-trusted-types-for 'script'` and SHA-256 hashes for every `<style>` and `<script>` block.
