# paolacappellazzi.github.io

Personal academic website built on a customized fork of the **Strata** template by HTML5 UP
(html5up.net/strata, CCA 3.0 license) &mdash; same base layout family as xavierkervyn.github.io
(fixed left sidebar), but deliberately de-styled from it: different accent color, different
fonts, and an independently-scrolling right pane instead of whole-page scroll (see "Layout
mechanics" below). Plain static HTML/CSS, no build step, hosted on GitHub Pages (user site,
served from the `main` branch root). `.nojekyll` is present so GitHub does not run its default
Jekyll processing.

**License note**: keep the "Design: HTML5 UP" credit link in every page's footer &mdash; it's
required by the CCA 3.0 license the template is used under.

**Theme**: accent color is `#c9974a` (warm amber, was Strata's default teal `#49bf9d`) &mdash;
defined via direct hex throughout `assets/css/main.css`, not a CSS variable, so a further color
change means find/replacing that hex. Headings use `Lora` (serif); body text uses `Inter` (sans),
both loaded via the Google Fonts `@import` at the top of `assets/css/main.css`.

## Structure

`index.html` is an overview/landing page: full intro (`#about`), then short teaser sections
(`#education`, `#research-interests`, `#notes-teaser`) that each end in a `ul.actions` button
linking to that topic's dedicated page, plus `#contact`. Detail lives on the dedicated pages, not
on the homepage. The homepage's education teaser links to `cv.html`, not a separate education page
&mdash; education and CV are merged into one page (a CV naturally includes one's education).

- `index.html` &mdash; home/overview, see above
- `research.html` &mdash; overview paragraph (with the INSPIRE profile link), three topic buttons
  (Cosmology, SYM amplitudes, Feynman integrals) that slide open a text panel below them
  (`assets/js/research-topics.js`; without JS all panels just show), and an "In my spare time"
  section with `.pill-list` pills (C*-algebraic approaches etc.). The panel texts are drafts written
  from the CV, to be edited; MathJax is still loaded via CDN for inline math
- `notes.html` &mdash; notes/resources as collapsible `<details><summary class="h2">...</summary>` blocks
  per topic, each containing `.publication-card` boxes with an `<ol>` of entries
- `personal.html` &mdash; "Beyond physics", laid out from the owner's sketch: two columns (stacked on narrow
  screens). Left: books lying flat in a pile on a shelf (plus a dashed, non-clickable "your
  suggestion!" book on top); each book is a button that opens a `<dialog>` pop-up ("What it's
  about" / "Why I like it", written in the HTML right below the shelf; `assets/js/book-dialogs.js`);
  right: sports, starting with
  hiking, with one cluster of overlapping, tilted snapshots. The photos are intentionally a bit crooked. Items marked "Placeholder"/placeholder images in the HTML (photos from `images/mountains-placeholder.svg` and
  `images/photo-placeholder.svg`) are to be replaced with real content
- `cv.html` &mdash; education list (`ul.clean-list`, under an `h3`), and a CV download button (no inline PDF
  viewer, deliberately; the section id `cv-embed` is a leftover name)
- `assets/css/main.css` &mdash; forked Strata stylesheet (accent color, fonts, and the
  `#content-scroll` layout rules are non-stock changes; everything else is unmodified template CSS)
- `assets/js/`, `assets/webfonts/` &mdash; Strata template assets; custom changes: the `medium` breakpoint in
  `main.js` (see Layout mechanics), plus `email-obfuscate.js` and `sticky-header.js` (both added, included on every page)
- `assets/CV.pdf` &mdash; the actual CV file linked from `cv.html`, built from `cv/main.tex`
- `cv/` &mdash; LaTeX source of the CV synced from Overleaf (`main.tex`, `latexmkrc`, `sync.sh`);
  `make sync-cv` / `make cv` in the root `Makefile` (see Common edits)
- `images/avatar.svg` &mdash; placeholder avatar (initials) shown in the header on every page
- `images/bg.jpg` &mdash; Strata's header background image

All five pages share the same `<header id="header">` (avatar/name/subtitle/nav) and
`<footer id="footer">` blocks &mdash; keep those two blocks in sync across pages if you edit one.
The nav in the header is `Home, Research, CV, Notes, Personal` (links separated by space, no dashes). On each page, the nav link for that page carries `class="current" aria-current="page"` (gold + underlined); the other links are white.

## Layout mechanics

`#header` is `position: fixed; width: 35%` (the dark sidebar) and never scrolls. Unlike stock
Strata (where the rest of the page just scrolls normally under the fixed sidebar), `#main` and
`#footer` are wrapped together in a `<div id="content-scroll">` that is itself the scrollable
element (`height: 100vh; overflow-y: auto; margin-left: 35%`), with `html, body { overflow:
hidden }` so the page itself never scrolls &mdash; only the right pane does. This only applies
above the 880px breakpoint (lowered from Strata's 980px so the layout stacks exactly when "Notes" in the
sidebar nav would wrap onto a second line; "Personal" and "CV" may wrap before that); below it, the stacked-layout media query makes the sidebar a header on
top (once its nav scrolls out of view, `sticky-header.js` slides in a compact fixed bar with only the centered nav) and `#content-scroll`
reverts to normal block flow (see the `@media screen and (max-width: 880px)` block in `main.css`).
The breakpoint appears in three places that must stay in sync: that CSS block, the `medium` range in
`assets/js/main.js` (it moves the footer in/out of the sidebar), and `assets/js/sticky-header.js`. **When adding a page**, wrap its `#main` + `#footer` in
`<div id="content-scroll">…</div>` exactly like the existing pages, or it will render full-width
under the fixed sidebar instead of scrolling correctly. Also add the new page to the nav `<h5>`
in the header block on all pages (see Structure above).

## Common edits

**Update the CV**: the CV is edited in Overleaf; `cv/` holds a synced copy. Download the Overleaf
project (Menu > Download > Source), then run `make sync-cv` (defaults to the unzipped folder
`~/Downloads/CV`) or `make sync-cv SRC=~/Downloads/<project>.zip`. `cv/sync.sh` copies the `.tex`
files with all comments stripped (`\begin{comment}` blocks and whole-line `%` comments, since the
Overleaf source has private details such as a phone number and home address in comments and this
repo is public), copies images/classes, warns about anything that looks like a phone number, then
runs `make cv`. `make cv` builds `cv/main.tex` with `latexmk` into `cv/build/` (gitignored) and
copies the PDF to `assets/CV.pdf`, which `cv.html` serves. Commit `cv/` and `assets/CV.pdf`. Don't
hand-edit `cv/main.tex`: the next sync overwrites it.

**Add a real photo**: replace `images/avatar.svg` with a real image (e.g. `images/avatar.jpg`) and
update the `src` on the `<img>` inside `.image.avatar` in the header block, on all pages.

**Add a note/resource**: in `notes.html`, add an `<li>` inside the relevant `.publication-card`'s
`<ol>`, or add a new `<details>` block following the existing pattern for a new topic.

**Add an upcoming event**: in `index.html` `#events`, copy the `<li class="event">` block inside
`ul.event-list` (newest/soonest first). Fill the gold date tile (`.event-days` = day or day range,
`.event-month`, `.event-year`; for a range across months use e.g. `28&ndash;2` / `Sep&ndash;Oct`),
the bold title, and the place plus optional `event page` link. Remove events once they have passed
(they stay in the CV's workshops list).

**Add a publication**: once there are papers to list, add a `.publication-card` block to
`research.html` following the pattern used on xavierkervyn.github.io/research.html and
dimitricorradini.github.io &mdash; title (`h4`), authors/description paragraph, and a line with
`(year) venue` plus `[InspireHEP]` / `[arXiv]` links.

## Deploying changes

No build step. Commit and push to `main`; GitHub Pages serves directly from the branch root
within a minute or two.

```
git add -A
git commit -m "..."
git push
```
