# Launch setup

User approved pushing and publishing to arifyali.com on December 30, 2026.

## GitHub setup

The user chose to make the repository public to use GitHub Pages without a paid plan. The repository is now public; Pages is enabled with build type `workflow`, custom domain `arifyali.com`, and repository variable `PAGES_ENABLED=true`.

The default branch was renamed from `master` to `main` at the user's request. The workflow builds and deploys updates to `portfolio/` on `main`, or via manual dispatch. Only the rendered site is uploaded, not planning notes, source history, or legacy assets. Actions and Quarto are pinned.

The GitHub domain binding is in place. The user saved the DNS cutover in Squarespace, and all five records were confirmed against the authoritative DNS server. Some recursive resolvers may still cache the previous parking records. HTTPS enforcement remains pending certificate issuance.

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

The runner image is explicitly set to Ubuntu 24.04 for repeatable builds. GitHub initially left the deployment runs queued without assigning any runner; no build-step error had occurred during that wait.
