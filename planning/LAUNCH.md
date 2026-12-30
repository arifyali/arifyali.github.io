# Launch setup

The user approved Netlify hosting and automatic deployment from GitHub main on December 30, 2026, after the GitHub runner investigation below.

## Netlify setup in progress

- Team: arifyali (existing Free team).
- Project: arifyali-portfolio.
- Site ID: 0469455d-c0b0-4b3a-9b6f-72e38ef95fa2.
- Intended production domain: arifyali.com.
- Source: arifyali/arifyali.github.io, branch main.
- Build: bash scripts/netlify-build.sh.
- Publish directory: portfolio/_site.
- Quarto version: 1.11.10; no application framework or npm dependency is required by the website.

The Netlify configuration has been prepared and schema-validated. Git linking, successful deployment and the custom-domain cutover must be verified before marking launch complete. Netlify CLI state is ignored by Git.

## GitHub runner investigation

The original workflow remained queued for over 40 minutes without a runner or any executed steps. Independent echo-only Linux and macOS jobs also remained queued. The built-in Pages workflow for pre-rendered HTML was tested and also did not receive a runner. Repository Actions are enabled; no active workflows across the user's owned repositories were consuming runner concurrency. No approval blockers or diagnostic annotations were exposed by the API. The user reported no billing warning.

The underlying GitHub scheduling cause is unconfirmed; only GitHub can inspect its internal scheduler/account state. A support report has been prepared separately. No ticket number has been received.

The repository remains public with default branch main and full original Git history. Pages was temporarily switched to the gh-pages snapshot for testing. PAGES_ENABLED is false, and the old custom workflow no longer triggers automatically on pushes. The DNS records still point at GitHub until Netlify accepts the domain and supplies the replacement records.

## Domain state before Netlify cutover

The user saved four GitHub Pages A records at @ (185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153) and www CNAME arifyali.github.io. These were verified at the authoritative DNS server. The _domainconnect record was retained. No email or unrelated DNS records were changed.

Replace only website hosting records when Netlify's project and domain configuration are verified. Keep existing Squarespace nameservers and unrelated records. Record the final targets and HTTPS verification here after cutover.
