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

`.github/workflows/pages.yml` builds on changes to the site on `master`, or on manual dispatch. It uploads only `portfolio/_site/`. Deployment runs when the repository variable `PAGES_ENABLED` is `true` and Pages is configured to use GitHub Actions. The Pages custom domain must be set to `arifyali.com`; DNS must point there before the custom-domain site works. See [launch notes](planning/LAUNCH.md) for status and setup.

The root CNAME reflects the intended domain; Actions-based Pages uses the repository Pages settings for the actual domain binding.

## Preserved history

The original R Markdown site and its assets remain at the repository root, with Git history intact. They are not included in the new deployment. Always preview `portfolio/` to see the new site.

[Architecture and content notes](planning/IMPLEMENTATION.md)
