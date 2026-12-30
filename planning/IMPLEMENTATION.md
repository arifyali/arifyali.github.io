> Launch update: The user approved pushing and publishing on December 30, 2026. The active workflow is now `.github/workflows/pages.yml`; the older example below records the original proposal. See [LAUNCH.md](LAUNCH.md) for current hosting and DNS status.

# Portfolio prototype

## Architecture

The new Quarto project lives in `portfolio/`, isolated from the preserved R Markdown site at the repository root. No production settings or DNS records were changed. Git history is retained on local branch `quarto-portfolio`, based on commit `21af46a`.

Quarto was chosen for QMD, R/knitr, Python/Jupyter and notebook authoring, static output, and limited maintenance overhead. The prototype uses Quarto 1.11.10, its bundled Bootstrap theme with custom SCSS, system fonts, and no additional JavaScript or analytics. Output is portable to any static host.

## Local use

Install Quarto, then from this repository:

```sh
quarto preview portfolio
quarto render portfolio
```

Rendered output is `portfolio/_site/`. It is ignored by Git. The root `index.html` remains the old site; always preview the Quarto project directory.

## Authoring

Edit the six top-level QMD pages. Add project case studies under `portfolio/projects/`. The article template under `portfolio/posts/` has `draft: true`; keep unfinished articles in draft. Add a Quarto listing to Writing once the first article is reviewed.

Use QMD with Python chunks through Jupyter or R chunks through knitr. Quarto also supports `.ipynb`; add `posts/**/*.ipynb` to the explicit project render list when introducing notebooks. Install only the relevant runtime and article dependencies. With `freeze: auto`, execute new or changed computational articles locally and commit their `_freeze` results. Re-render deliberately when external data changes. Test the corresponding runtime when adding the first executable article; this prototype has no computational articles.

## Audit findings

- Private repository; default branch `master`; one branch at audit time.
- Latest commit: January 10, 2023, `Create CNAME`.
- One R Markdown homepage and checked-in rendered HTML with `output_dir: .`.
- No checked-in CI workflows, dependency lockfiles or automated tests.
- Legacy browser assets include Bootstrap 3.3.5 and multiple versions of jQuery, Leaflet bindings and htmlwidgets.
- Repository metadata says `has_pages: false`. Detailed Pages settings were unavailable through the connector; historical publishing source is unverified.
- README references arifyali.com, while CNAME contains arifyali.me. Both are preserved.

## Content decisions

Preserved education, professional profile links, historical AWS/D2AS background, the R community connection, and the ballot-dropoff project. Preserved original files and headshot in the repository, but omitted the headshot from the first design pending review. The location map and pandemic-era personal material remain in the old source and are omitted from the new portfolio.

No employment dates, performance metrics, business offerings, or proprietary details were added. Signifyd responsibilities, Amazon chronology and project outcomes need user-supplied detail. The Staff goal is not presented as an existing title. Historical external project links are references, not verified live services.

## Next phases

1. Review local appearance and factual copy.
2. Supply public-safe role descriptions, dates if desired, and case study details. Decide whether to use the existing headshot and publish an email address.
3. Add the first original technical article and validate its computation environment.
4. After approval, activate the proposed workflow, configure GitHub Pages, confirm account eligibility for Pages from a private repo, and resolve the .com/.me domain mismatch. Do not change repository visibility as an implicit workaround.
5. Before commercial features, review hosting terms and move the static output to a suitable host if necessary.

## Deployment proposal

`planning/pages-workflow.yml.example` is an inactive proposal, outside `.github/workflows`. It builds the `portfolio/` project and uploads only `_site`, which excludes the root legacy source and CNAME. On activation, replace action version tags with reviewed full commit SHAs if desired. Keep production deployment manual initially; enable push deployment after the domain and Pages settings are confirmed.

No push, remote branch, deployment or domain change is included in this local prototype.

## Updated content direction

The user-supplied updated professional background supersedes legacy R Markdown professional information. Signifyd: November 2026–present; Amazon: January 2017–June 2026 (end date corrected by the user after reviewing the departure post), presented as one employer. Individual Amazon team dates and accomplishments remain unspecified. No explanation of the gap is inferred. Education uses full degree names. Technical expertise and interests reflect supplied facts, without quantified achievements or endorsements.

Writing is a hosting-neutral index. Substack is under consideration; no publication URL or subscription embed has been invented. If selected, link to articles externally while retaining this page as a durable index. Keep local QMD support available for reproducible analyses. Potential coaching, consulting and education offerings are not advertised as active services.

## Public repositories

Added three user-selected public repositories after reviewing their READMEs. Descriptions summarize documented scope, not verified correctness or production readiness. Experiment Analysis is explicitly labeled in development; its README says components are incremental and WorkflowManager is coming soon. Career Coach Skill is presented as a public tool rather than an active coaching service. No private coaching state or employer materials were accessed. The regression notebook has not been executed as part of this website work.

## LinkedIn writing index

Reviewed all 18 user-supplied LinkedIn posts through their public pages. Public structured metadata identifies Arif Ali as author and supplies publication dates. Display dates use month/year to avoid ambiguity between UTC and local calendar days. `writing-sources.json` records the original short links, canonical URLs, source headlines, editorial titles, summaries and dates. Raw HTML and post bodies remain in the intermediate workspace, outside this repository and site output.

Writing features six posts on shared infrastructure, reusable systems, runbooks, professional judgment, regression fundamentals and the career coach tool. The other twelve appear in a compact reverse-chronological archive. All links use canonical public LinkedIn URLs with tracking parameters removed. Titles are shortened and summaries are editorial, not representations of separate publications. The homepage features two systems-focused posts. No engagement counts, comments, personal family details, employer performance metrics, or full post bodies are republished.

Substack remains optional: this index can link to multiple publishing platforms without changing the rest of the website. There are no subscription embeds or invented publication URLs. For new writing, edit `portfolio/writing.qmd`; the source manifest is an audit record, not a build dependency.

The user confirmed June 2026 as the Amazon end date, superseding the earlier January 2026 date. The Experience page reflects the correction.
