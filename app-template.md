---
# Copy this file to _apps/<short-kebab-name>.md and fill it in.
# Delete any optional field you don't know instead of guessing.
layout: app
title: Example App Name
description: One or two sentences — what it is and why kids like it.
developer: Developer Name

# One or more from _data/taxonomies.yml:
categories:
  - Educational
# One or more of: 2-4, 5-7, 8-12
age_groups:
  - "5-7"
# One of: free, in-app-purchase, paid, subscription, netflix
# (netflix = a Netflix Games edition; needs a Netflix subscription)
pricing: free
# Optional, e.g. "£2.99 one-off" — delete if unsure:
# price_note: ""

# Download the app's icon and save it here (never hotlink the Play CDN —
# those URLs return HTTP 429 errors):
icon: /assets/icons/example-app-name.jpg

# Ads policy: false = ad-free. true = the free version has ads, but paying
# for the premium/subscription upgrade removes them (price_note must say so).
# Paid apps that show ads are never listed.
ads: false

# Link to the app on the Play Store so visitors can get it.
# Paste the full store URL (preferred):
play_store_url: https://play.google.com/store/apps/details?id=com.example.app
# …or just give the Android package name and we'll build the link:
# package_id: com.example.app

tags:
  - example keyword

# Short reviews in plain words — no star ratings.
# Two types: parent and kid. The home page shows only how many reviews
# there are; all of them appear, grouped by type, on the app's own page.
# Delete this block if you have none yet.
reviews:
  - type: parent
    text: One sentence about what you/your child enjoyed.
    author: Your name or "Parent of a 6-year-old"
  - type: kid
    text: What your child said about it, in their words.
    author: "Kid, age 7"
  - type: parent
    text: Anything to watch out for, e.g. purchases to disable or scary bits.
    author: Another parent
---

Write one or two short paragraphs here. This becomes the longer description
on the app's page: what the app does, how a session feels, what (if
anything) parents should turn off or watch out for.
