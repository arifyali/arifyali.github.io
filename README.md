# Arif Ali — professional portfolio

Source for **[arifyali.com](https://arifyali.com)**, built with Quarto and hosted on Netlify. GitHub stores the source; Netlify builds and publishes updates automatically when changes are pushed to `main`.

## Local preview

Install [Quarto](https://quarto.org/docs/get-started/) (the production build uses **1.11.10**), then run from the repository root:

```sh
quarto preview portfolio
```

The current website lives in `portfolio/`:

- Edit `.qmd` pages for content, including `writing.qmd` for LinkedIn, Substack, or local article links.
- Edit `portfolio/theme.scss` for styling. The cream and green palette follows the CausAli logo in `portfolio/assets/causali-logo.webp`; Manrope is self-hosted in `portfolio/assets/fonts/` with its SIL Open Font License.
- Edit `portfolio/_quarto.yml` for navigation and site configuration.
- Keep unfinished articles marked as drafts. The supplied article template is explicitly excluded from rendering.

To check a production build locally:

```sh
quarto render portfolio
```

Rendered files go to `portfolio/_site/`, which is ignored by Git. Python or R is needed only when executing an article that uses that runtime. Execute computational articles locally and commit their Quarto `_freeze` results so routine Netlify builds can reuse them without installing those environments.

## Content and voice

Read [WRITING_STYLE.md](WRITING_STYLE.md) before changing page copy or article summaries. It covers Arif’s voice, examples, factual boundaries, and the LinkedIn posts used as references. [AGENTS.md](AGENTS.md) directs coding agents to the same guide.

## CausAli on Substack

[arifyali.com/causali](https://arifyali.com/causali) redirects to [causali.substack.com](https://causali.substack.com/). CausAli is intentionally unlisted on the Writing page until at least two articles are published on Substack. `netlify.toml` also forwards paths below it, so a future link such as `/causali/p/post-slug` keeps its path when redirecting to Substack.

Both rules use temporary HTTP 302 redirects so the destination can change later. To update it, edit the `to` values in both rules and push to `main`. Netlify handles these redirects; a plain Quarto preview does not.

If the publication gains traction, the intended next address is `causali.arifyali.com`. Set up that custom domain through Substack first, then update the redirect destinations. The current setup uses the existing Netlify site without DNS changes.

## Publish an update

After editing and previewing the site on `main`:

```sh
git add portfolio
git commit -m "Update portfolio content"
git push origin main
```

Netlify receives the GitHub webhook, builds the site, and publishes the successful build. No manual upload, GitHub Actions run, or Netlify CLI command is needed for ordinary updates. A failed build leaves the previous published version live.

Check build progress and logs under **Deploys** in the [Netlify project dashboard](https://app.netlify.com/projects/arifyali-portfolio).

## Netlify configuration

| Setting | Value |
| --- | --- |
| Project | `arifyali-portfolio` |
| Production branch | `main` |
| Base directory | Repository root |
| Build command | `bash scripts/netlify-build.sh` |
| Publish directory | `portfolio/_site` |
| Primary URL | `https://arifyali.com` |
| Alternate URL | `https://www.arifyali.com` redirects to the primary URL |

[netlify.toml](netlify.toml) defines the build command and publish directory. [scripts/netlify-build.sh](scripts/netlify-build.sh) downloads pinned Quarto 1.11.10 into a temporary directory, renders the project, and checks that drafts and planning files are excluded. Only the rendered site is published.

Netlify manages the HTTPS certificate and enforces HTTPS. DNS remains managed through Squarespace, with these website records:

| Type | Name | Target |
| --- | --- | --- |
| A | `@` | `75.2.60.5` |
| CNAME | `www` | `arifyali-portfolio.netlify.app` |

Normal content updates do not require DNS changes. Local `.netlify/` state is ignored by Git.

## Original site and GitHub Pages

The original R Markdown site and its assets remain at the repository root, with Git history intact. They are not deployed by Netlify; always preview `portfolio/` to see the current site.

GitHub Pages is no longer the production host. Its previous workflow has no automatic push trigger, and `PAGES_ENABLED` is `false`. The `gh-pages` branch contains the historical pre-rendered troubleshooting snapshot; it is not the source for Netlify updates.

See [launch notes](planning/LAUNCH.md) and [architecture and content notes](planning/IMPLEMENTATION.md) for background.
