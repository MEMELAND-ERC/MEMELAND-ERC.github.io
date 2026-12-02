# Activities / News Post Instructions

Use this file when creating or updating news posts in `Activities/news/`.

## File path

```
Activities/news/YYYY-short-description.qmd
```

- Use lowercase kebab-case: `2026-coring-iceland.qmd`
- Prefix with the year (or `YYYY-MM-` if the month matters): `2026-03-myvatan-coring.qmd`
- Never use spaces or special characters in file names

## Required frontmatter

```yaml
---
title: "Post Title Here"
date: YYYY/MM/DD
date-format: long
date-modified: last-modified
description: "One or two sentences shown in the news card. Keep under 200 characters."
image: "../../Materials/photos/your-photo.jpg"
categories: [uit, fieldwork, coring]
sidebar: false
---
```

### Frontmatter rules

- `title:` — required; wrap in quotes if it contains a colon
- `date:` — required; use `YYYY/MM/DD` format (forward slashes, **not** dashes)
- `date-format: long` — always include exactly this
- `date-modified: last-modified` — always include exactly this
- `description:` — required; wrap in quotes; keep concise (≤ 200 characters)
- `image:` — optional; relative path from the news file to the image in `Materials/photos/`; omit entirely if no real image is available. The news page (`Activities/activities.qmd`, `image-placeholder`) then shows the default banner `Materials/photos/banners/memeland-news-banner.jpg` on the post's card. Never use a photo without permission to publish it.
  - Exception: a hiring post (`recruitment` category) without a photo uses the team banner: set `image: "../../Materials/photos/banners/memeland-team-banner.jpg"` and add it in the body as an image block (see Image insertion) with the caption `: *AI-generated image for illustrative purposes only.*`
  - Both banners are AI-generated illustrations with the official MEMELAND logo. Never generate or redraw the logo; use `Materials/Logos/MEMELAND.png`.
- `categories:` — required; list of tags in square brackets (see Category tags below)
- `vacancy_status:` — required for hiring posts; use `open` or `closed`
  - A post with `vacancy_status: closed` is archived: it disappears from the News page and the team pages and is listed only under "Closed Positions" on the Work with us page (`JoinUs/join_us.qmd`). The post's own page stays online, so links keep working, and gets a "This position has been filled" box at the top automatically (`_filters/vacancy-closed-notice.lua`, enabled for all posts in `Activities/news/_metadata.yml`).
  - When a request says a position is filled or closed, set `vacancy_status: closed` and change nothing else. Do not add `[FILLED]`, a notice of your own, or similar to the title, description or body.
- `expiry_date:` — optional for hiring posts; use `YYYY/MM/DD` for the application deadline
- `sidebar: false` — always include

### Category tags

**Team tags** — use exactly these spellings:

| Tag | Institution |
|-----|------------|
| `uit` | UiT — The Arctic University of Norway |
| `oxford` | University of Oxford |
| `eawag` | Eawag (Swiss Federal Institute of Aquatic Science and Technology) |
| `salzburg` | University of Salzburg |
| `cuni` | Charles University Prague |

**Free-form tags** (examples):
- `fieldwork`, `coring`, `conference`, `workshop`, `outreach`, `publication`, `collaboration`, `media`

Use `media` for external press coverage or institutional news stories about MEMELAND.
Use `recruitment` for vacancies so they can appear automatically on the Work with us page.

You may combine both: `categories: [fieldwork, coring, uit, oxford]`

## Standard content structure

News posts are published in **English only**. No language variant files are needed.

## Content faithfulness rule

**Use the submitter's text verbatim.** Do not paraphrase, expand, summarise, or add sentences not present in the issue. The only permitted editorial changes are:

- Fixing obvious typos
- Applying the required Markdown/callout structure
- Splitting a wall of text into the recommended sections when it makes the structure clearer

If the issue text is thin or vague, use it as-is and leave the gaps empty rather than inventing content. Do not add marketing language, benefit statements, or background sentences that were not submitted.

### Recommended sections (adapt as needed)

1. **Opening paragraph** — 2–4 sentences: what happened, where, why it matters
2. **Key Information callout** (optional) — dates, location, link
3. **Background** — context and significance for MEMELAND
4. **Details** — what happened / programme / outcomes
5. **Photo** — if available (see image insertion below)
6. **Resources** — links (optional)

### Key Information callout pattern

```markdown
::: {.callout-note}
## Key Information

📅 **Date:** DD Month YYYY

🗺️ **Location:** City, Country

🔗 **More info:** [Link title](https://example.com)
:::
```

### Image insertion

```markdown
![Description of the photo.](../../Materials/photos/your-photo.jpg){fig-align="center" fig-alt="Description of the photo."}

: *Caption: What is shown and photographer credit. Photo: Jane Doe / UiT.*
```

- Always include `fig-alt` equal to a description of the image (accessibility requirement)
- Relative path goes two levels up from `Activities/news/` to reach repo root, then into `Materials/photos/`
- Place image files in `Materials/photos/` before referencing them

### Optional callouts

```markdown
::: {.callout-tip}
## How to get involved

Describe registration, contact, or next steps.
:::
```

## Listing auto-discovery

`Activities/activities.qmd` lists all files in `Activities/news/` automatically via Quarto's listing feature, except hiring posts with `vacancy_status: closed` (see Frontmatter rules).

**Do NOT edit `Activities/activities.qmd` to add, change or remove a post** — posts appear in the listing as soon as the file is placed in `Activities/news/` and the site is rendered. Its listing settings are changed only by the maintainer.

## Reference files

- `Activities/_template.qmd` — blank template to copy for new posts
- `Activities/news/test.qmd` — full fictional example showing every section
