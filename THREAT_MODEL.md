# Threat Model — aemi.studio

## Inputs

| Input | Trust | Limit | Tests |
|---|---|---|---|
| Site source files (`Sources/Site/`) | Repo-controlled Swift 6.4 | Compiled with strict Swift 6 concurrency, warnings-as-errors, `AemiCSSLinter`, `WHATWGValidator`, and `SiteAuditor` | `Site build` / `Site check` |
| Static media assets (`assets/images/`, `assets/fonts/`) | Checked-in repo assets | Strict CSP `_headers`, `/assets/*` `X-Robots-Tag: noindex`, zero third-party origins | `.github/workflows/ci.yml` |
| Redirect rules (`_redirects`) | Repo-controlled Cloudflare rules | Parsed and validated at build time | `Site build` |

## Trust boundaries

- **Static output (`dist/`) → Cloudflare Pages:** Zero client-side JavaScript beyond hashed Speculation Rules; every `<style>` and `<script>` block is SHA-256 hashed into `_headers`.
