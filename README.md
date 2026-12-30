# Arif Ali — professional portfolio

Source for [arifyali.com](https://arifyali.com), built with Quarto 1.11.10.

## Preview and edit

Install [Quarto](https://quarto.org/docs/get-started/), then run:

```sh
quarto preview portfolio
```

Edit QMD pages in `portfolio/`, styling in `portfolio/theme.scss`, and navigation in `portfolio/_quarto.yml`. Writing links can point to LinkedIn, Substack or local articles. Unfinished articles stay drafts; the supplied article template is explicitly excluded from rendering.

For a production build:

```sh
quarto render portfolio
```

Output lives in `portfolio/_site/` and is ignored by Git. Python or R is needed only when executing an article that uses that runtime. Commit frozen results for computational articles so routine site builds do not need those environments.

## Deployment

Production hosting is being moved to Netlify. The source remains in this GitHub repository, and `main` is the production branch.

`netlify.toml` declares the build command (`bash scripts/netlify-build.sh`) and publish directory (`portfolio/_site`). The build script installs pinned Quarto 1.11.10 into a temporary directory and renders the website. Once the Git connection is configured, Netlify builds and publishes pushes to `main` without depending on GitHub Actions runners.

Routine updates: edit the QMD content, preview with `quarto preview portfolio`, then commit and push to `main`. No Netlify dashboard work should be needed for ordinary content updates.

The previous Pages workflow remains available for historical reference but its automatic push trigger is disabled during the migration. The `gh-pages` branch contains the pre-rendered diagnostic snapshot. See [launch notes](planning/LAUNCH.md) for the verified hosting state and remaining setup.

## Preserved history

The original R Markdown site and its assets remain at the repository root, with Git history intact. They are not included in the new deployment. Always preview `portfolio/` to see the new site.

[Architecture and content notes](planning/IMPLEMENTATION.md)
