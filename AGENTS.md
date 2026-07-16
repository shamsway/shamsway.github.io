# AGENTS.md

This file provides guidance to Codex (Codex.ai/code) when working with code in this repository.

## About

Jekyll-based blog hosted on GitHub Pages at [networkbrouhaha.com](https://networkbrouhaha.com). Theme: `jekyll-theme-modernist`.

## Commands

**Run locally (with drafts and future-dated posts):**
```bash
./serve.sh
# or equivalently:
bundle exec jekyll serve --drafts --future
```

**Install dependencies (macOS):**
```bash
./install.sh
```

## Post Format

Posts live in `_posts/` with filename `YYYY-MM-DD-slug.md`. Required front matter:

```yaml
---
layout: post
theme: jekyll-theme-modernist
title: "Post Title"
date: YYYY-MM-DD
comments: true
excerpt: Short description shown in previews and Twitter cards.<p>
---
```

- `comments: false` disables Disqus on a per-post basis
- `image: /resources/...` sets a Twitter large-card image; omitting it falls back to the site title image
- Drafts go in `_drafts/` (no date in filename needed)

## Images/Resources

Post images live under `resources/YYYY/MM/` (e.g., `resources/2023/01/image.png`). Reference them with root-relative paths like `/resources/2023/01/image.png`.

Image embedding pattern used in posts:
```markdown
{: .center}
[![](/resources/YYYY/MM/image.png)](/resources/YYYY/MM/image.png){:.drop-shadow}
```

## Architecture

- `_layouts/default.html` — base layout; includes nav links (About, Links, Presentations), social icons, Disqus integration, and analytics (production only via `jekyll.environment == 'production'`)
- `_layouts/post.html` — wraps `default.html`; renders post date with ordinal suffix and `{{ content }}`
- `_config.yml` — site metadata, permalink scheme (`/:year/:month/:title/`), pagination (10/page), plugins, author info
- `_includes/analytics.html` — Google Analytics snippet, only injected in production builds
- `_sass/` — SCSS overrides on top of the modernist theme
- `_site/` — generated output, not committed (should stay in `.gitignore`)

## Deployment

Pushing to `master` triggers GitHub Pages to build and deploy automatically. No CI config needed.
