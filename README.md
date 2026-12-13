# Awesome Android Games for Kids

A hand-picked, parent-reviewed catalogue of Android games and apps that are
great for kids. Short honest descriptions and plain-language reviews — no star
ratings and no sponsored listings.

**Live site:** https://chrisbaume.github.io/awesome-android-games-for-kids/

## How it works

This is a [Jekyll](https://jekyllrb.com/) site with no plugins and no
JavaScript frameworks. Each app is a single Markdown file in [`_apps/`](_apps/):

```
_apps/number-zoo.md      ← all of an app's metadata lives here
assets/icons/number-zoo.svg
```

Jekyll turns each file into a page at `/apps/<name>/`, and the home page
renders a card per app. Filtering/sorting on the home page is a small
dependency-free script ([`assets/js/filter.js`](assets/js/filter.js)) — search,
category, age group, price, and sorts (featured, title, newest, youngest,
free-first), all reflected in the URL so filtered views are shareable.

Controlled vocabularies (categories, age groups, pricing types) live in
[`_data/taxonomies.yml`](_data/taxonomies.yml) and drive both the filter
dropdowns and the validator, so the site and the checks can never drift apart.

## Contribute

See the [contribute page](contribute.md) — copy
[`app-template.md`](app-template.md) to `_apps/<name>.md`, fill it in, add an
icon, open a PR. CI validates the data before anyone has to look at it.

## Run it locally

```sh
bundle install
bundle exec jekyll serve   # http://localhost:4000
ruby scripts/validate_apps.rb   # check the app data without building
```

Requires Ruby 3.x. On this machine use Ruby 3.3.8 (the default 3.5.0-preview
has a broken `sass-embedded`/`google-protobuf` native gem — note the site uses
plain CSS, no Sass, so it's unaffected on GitHub Actions).

## Deploy (GitHub Pages)

Deployment is handled by [`.github/workflows/pages.yml`](.github/workflows/pages.yml):
push to `main` → build with Jekyll 4 → deploy to Pages.

One-time setup after pushing to GitHub:

1. Repo **Settings → Pages → Build and deployment → Source: GitHub Actions**.
2. Push to `main` (or run the workflow manually from the Actions tab).
3. The site appears at `https://<owner>.github.io/awesome-android-games-for-kids/`.

## Data status

The catalogue contains 76 real entries merged and de-duplicated from three
family Play Library exports (two kids' tablets plus a parent's library):
305 unique apps were reduced by removing system/utility apps, general-audience
apps, ad-supported editions where a paid/ad-free edition exists, paid apps
that show ads, and apps whose Play listings have been removed. Pricing and
ads status on each entry were checked against the live Play Store listing.

Icons are downloaded and hosted locally under `assets/icons/`
(remote Play CDN URLs rate-limit visitors with HTTP 429 errors).
Entries have no user reviews yet — `reviews` can be added per app in
`_apps/<name>.md` as families contribute them. The raw exports are
git-ignored and never published.

## Layout

| Path | What it is |
|---|---|
| `_apps/*.md` | One file per app (metadata + long description) |
| `_data/taxonomies.yml` | Categories, age groups, pricing types |
| `_layouts/default.html`, `_layouts/app.html` | Page frames |
| `_includes/app-card.html` | Home-page card |
| `assets/js/filter.js` | Search/filter/sort |
| `assets/css/` | Plain CSS (dark-mode aware) |
| `scripts/validate_apps.rb` | Data validator (stdlib-only Ruby) |
| `app-template.md` | Starter file for new apps |
