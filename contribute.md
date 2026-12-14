---
layout: default
title: Contribute
permalink: /contribute/
description: How to add or edit an app listing on Awesome Android Games for Kids.
---

# Contribute

Anyone can suggest an app. The whole site is built from one small file per app in `_apps/`, so you only need to edit (or add) a single text file and open a pull request.

## Add an app in 4 steps

1. **Copy the template** — take `app-template.md` from the repository root and save it as `_apps/<short-kebab-name>.md` (e.g. `_apps/number-zoo.md`).
2. **Fill in the fields** — see the field guide below. Delete fields you don't know rather than guessing.
3. **Add the icon** — download the app's icon (e.g. from its Play Store listing) and save it to `assets/icons/<same-name>.jpg`. Please don't hotlink the Play CDN URL — those return HTTP 429 errors for visitors.
4. **Open a pull request** — CI checks your file automatically (required fields, sensible categories, icon present). A maintainer will review the wording and merge.

To preview locally:

```sh
bundle install
bundle exec jekyll serve   # http://localhost:4000
```

## Field guide

| Field | Required | Notes |
|---|---|---|
| `title` | ✅ | The app's name as shown on the Play Store. |
| `description` | ✅ | One or two sentences. What it is and why kids like it. |
| `categories` | ✅ | One or more from the list in `_data/taxonomies.yml` (e.g. `Educational`, `Racing`). |
| `age_groups` | ✅ | One or more of `2-4`, `5-7`, `8-12`. Pick every band it suits. |
| `pricing` | ✅ | One of `free`, `in-app-purchase`, `paid`, `subscription`, `netflix` (a Netflix Games edition — needs a Netflix subscription). |
| `price_note` | — | Optional detail, e.g. `£2.99 one-off` or `£4.99/month after free trial`. Prices change; keep it vague if unsure. |
| `icon` | ✅* | Local file you have downloaded to `assets/icons/<name>.jpg`. Never use a remote Play CDN URL — they rate-limit visitors with HTTP 429 errors. *May be omitted if you don't have one — a fallback tile is shown. |
| `developer` | — | Who makes it. |
| `ads` | ✅ | `false` = ad-free. `true` if the free version shows ads that a paid premium/subscription upgrade removes — `price_note` must explain this (e.g. “In-app purchases remove ads”, “Super subscription removes ads”). Paid apps that show ads are never listed. |
| `play_store_url` | ✅* | Full Play Store link so visitors can get the app, e.g. `https://play.google.com/store/apps/details?id=com.example.app`. *Or give `package_id` instead and the link is built for you. |
| `package_id` | — | Android package name (e.g. `com.example.app`); alternative to `play_store_url`. |
| `tags` | — | Free-form keywords for search (e.g. `dinosaurs, phonics`). |
| `reviews` | — | Short plain-language reviews in two types: `type: parent` and `type: kid`, **no star ratings**. The home page shows only the total number of reviews; the app's page shows all of them, grouped and badged (👪 Parent / 🧒 Kid). Each entry needs `type` and `text`, and should have an `author` (e.g. “Parent of a 6-year-old”, “Kid, age 8”). Keep them to a sentence or two and paraphrase rather than copying Play Store reviews wholesale. |
| `featured` | — | `true` to surface in the default sort. Maintainers only, please. |
| `listed_on` | — | `YYYY-MM-DD`. Maintainers set this when merging. |

The body of the file (below the front matter) becomes the longer description on the app's page — a short paragraph or two is plenty.

## Review guidelines

- Write like a parent to a parent: what your child enjoyed, anything to watch out for (ads, in-app purchases, scary bits).
- No star ratings, scores or rankings — just words.
- One or two reviews per type per app is enough. Don't write reviews for apps you haven't used.
- Kid reviews should be what your own child actually said (ask them!), kept short and in their words.
- Example entries are normally labelled as examples — real reviews should be from real people in the family/community.
