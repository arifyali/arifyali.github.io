# Launch setup

User approved pushing and publishing to arifyali.com on December 30, 2026.

## Current blockers

GitHub rejected Pages activation with: `Your current plan does not support GitHub Pages for this repository.` The source repository remains private pending the user's hosting choice. No plan purchase or visibility change has been made implicitly.

arifyali.com currently resolves to Squarespace parking addresses:

- 198.185.159.144
- 198.185.159.145
- 198.49.23.144
- 198.49.23.145

www.arifyali.com points to ext-sq.squarespace.com. The domain uses Squarespace/NS1 nameservers. No DNS records have been changed.

## GitHub setup

After Pages eligibility is resolved, enable Pages with build type `workflow`, set its custom domain to `arifyali.com`, set repository variable `PAGES_ENABLED=true`, and dispatch the Pages workflow. The build must pass before deployment. Actions are pinned to official release commits; Quarto is pinned to 1.11.10.

Only the rendered site is uploaded, not planning notes, source history, or legacy assets. Old content remains in the repository for preservation. No custom domain is implicitly bound by a CNAME file with Actions-based Pages.

## DNS cutover

Once GitHub has accepted the domain, replace the four Squarespace A records for host `@` with:

| Type | Host | Value |
| --- | --- | --- |
| A | @ | 185.199.108.153 |
| A | @ | 185.199.109.153 |
| A | @ | 185.199.110.153 |
| A | @ | 185.199.111.153 |
| CNAME | www | arifyali.github.io |

Replace the www record currently pointing to ext-sq.squarespace.com. Preserve unrelated MX, TXT, mail, verification and other host records. No nameserver change is needed. No AAAA records were returned during inspection; if any are later found pointing elsewhere, resolve them before cutover.

Wait for DNS and GitHub certificate provisioning, then enable HTTPS enforcement. Verify the apex, www redirect, and all seven public pages over HTTPS.

References: [GitHub domain configuration](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site), [Pages sources](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).
