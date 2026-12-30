# Launch setup

The user approved Netlify hosting and automatic deployment from GitHub main on December 30, 2026, after the GitHub runner investigation below.

## Netlify deployment

- Team: arifyali (existing Free team).
- Project: arifyali-portfolio.
- Site ID: 0469455d-c0b0-4b3a-9b6f-72e38ef95fa2.
- Intended production domain: arifyali.com.
- Source: arifyali/arifyali.github.io, branch main.
- Build: bash scripts/netlify-build.sh.
- Publish directory: portfolio/_site.
- Quarto version: 1.11.10; no application framework or npm dependency is required by the website.

The configuration has been schema-validated and the site has been built and published successfully on Netlify. All seven public pages passed desktop/mobile checks; 18 writing links and the corrected Amazon date were verified.

Netlify is linked to the GitHub repository with production branch main, build command bash scripts/netlify-build.sh, publish directory portfolio/_site, and stop_builds=false. GitHub webhook 731927929 is active for push/pull_request/delete events, and the Netlify deploy key is read-only. Local Netlify CLI state is ignored by Git.

The domain arifyali.com is registered on this project with alias www.arifyali.com. The user saved the DNS cutover; authoritative DNS and public resolvers show @ A 75.2.60.5 and www CNAME arifyali-portfolio.netlify.app.

Netlify issued a managed certificate for both names on December 30, 2026; force_ssl=true. TLS verification succeeded against Netlify's endpoint, www redirects to https://arifyali.com/, and a fresh Chrome session loaded all seven public pages over HTTPS at desktop and mobile widths. No browser errors or horizontal overflow were observed. A local OS DNS cache still returned the old GitHub endpoint during a curl check, so not every resolver had refreshed at verification time.

End-to-end automatic deployment was verified by pushing commit bf1060cf684e47df31c90a26c920c67a46c816a3 to main. Netlify automatically built and published deploy 6b3558bb2df1fbe7e5caf448 at 2026-12-30 19:17:31 UTC. No GitHub Actions runner was involved.

## GitHub runner investigation

The original workflow remained queued for over 40 minutes without a runner or any executed steps. Independent echo-only Linux and macOS jobs also remained queued. The built-in Pages workflow for pre-rendered HTML was tested and also did not receive a runner. Repository Actions are enabled; no active workflows across the user's owned repositories were consuming runner concurrency. No approval blockers or diagnostic annotations were exposed by the API. The user reported no billing warning.

The underlying GitHub scheduling cause is unconfirmed; only GitHub can inspect its internal scheduler/account state. A support report has been prepared separately. No ticket number has been received.

The repository remains public with default branch main and full original Git history. Pages was temporarily switched to the gh-pages snapshot for testing. PAGES_ENABLED is false, and the old custom workflow no longer triggers automatically on pushes. DNS now points at Netlify. Obsolete GitHub Pages and diagnostic runs were canceled; their records remain for the support report.

## Domain state before Netlify cutover

The user saved four GitHub Pages A records at @ (185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153) and www CNAME arifyali.github.io. These were verified at the authoritative DNS server. The _domainconnect record was retained. No email or unrelated DNS records were changed.

Replace only website hosting records when Netlify's project and domain configuration are verified. Keep existing Squarespace nameservers and unrelated records. Record the final targets and HTTPS verification here after cutover.

## Current Netlify DNS records

Replace the four GitHub A records with a single A record at @ pointing to 75.2.60.5. Set www CNAME to arifyali-portfolio.netlify.app. Preserve the Squarespace nameservers, _domainconnect and unrelated records. These targets are from Netlify's official external-DNS documentation; no nameserver migration is needed.
