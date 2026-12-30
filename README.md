# Chelsy Schnabel Portfolio

My portfolio site, in plain HTML, CSS, and JavaScript with no build step. Edit the files in any text editor and the change goes live on the next push.

## Publish on GitHub Pages

The site is published by a GitHub Actions workflow (`.github/workflows/deploy.yml`). On every push to `main` it renders the Learning Product Sample PDF from its Quarto source, draws the page images for its card, and publishes the site. Nothing to build by hand.

One-time setup: in the repo, open **Settings > Pages**, and under "Build and deployment" set **Source** to **GitHub Actions**.

To watch a build, or to rerun one, open the **Actions** tab. A build takes about two minutes. If it fails, the live site keeps the last version that worked.

## What's where

- `index.html`: the page content. Work samples are the cards under "Work samples."
- `style.css`: colors, fonts, and layout. The color palette and the two fonts are at the top.
- `script.js`: the skills list (edit tools and levels there), the level filter, and the new-tab links.
- `assets/headshot.jpg`: the portrait.
- `high-low-case-study.html`, `case-study.css`, `case-study.js`: the High Low product case study page. It loads `style.css` first, then `case-study.css`. Its Jira screenshots are in `assets/case-study/` (`.webp` on the page, `.png` for the full-size links).
- `files/`: downloadable files (High Low teacher edition and card decks, and the MATH 252 course plan).
- `files/learning-product-sample/`: the Quarto source for the Learning Product Sample (see its README). Edit `product-sample.qmd` and push; the workflow builds `files/Schnabel_Learning_Product_Sample.pdf` and the page images in `assets/sample/`. Those two are build output, so they are not stored in the repo.
- `.github/workflows/deploy.yml`: the build-and-publish workflow.
- `teaching-high-low.html`: Teaching High Low case study page
- `who-pays-first.html`: Who Pays First? case study page
- `course-page.css`: Small add-on styles for the Who Pays First and Teaching High Low case study pages (video, screenshot pairs, to-do notes), Loads after your style.css and case-study.css, which it reuses.
- `assets/high-low-pd/`: 4 screenshots, .webp for the page and .png for the full-size click, walkthrough MP4 and captions being added
- `assets/cob-scenario/`: 4 screenshots, same pattern as high-low-pd, walkthrough MP4 and captions being added

## Adding a work sample

Copy one `<li class="card">` block and edit it. The `data-levels` attribute controls the level filter. Use any of `k5 68 912 ug grad`, separated by spaces.

## Before you share the link

- Check it in a private browser window and on your phone.
- Run it through WAVE (https://wave.webaim.org) for an accessibility pass.
- Remember the repo is public, including its history. Anything committed once stays findable even after you delete it.
