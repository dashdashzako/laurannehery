# CLAUDE.md

Hugo site for www.laurannehery.fr. The theme lives in `themes/laurannehery/`.
See `README.md` for details.

## Tooling

- Hugo and Node are not installed locally: everything runs through `make`,
  which uses Docker. `make dev`, `make build`, `make lint`, `make hooks`.
- Versions are pinned in the `Makefile` (Hugo image, Node image) and in
  `.github/workflows/gh-pages.yml`; keep both in sync when bumping.

## Git and pull requests

- Commit messages follow Conventional Commits (`feat:`, `fix:`, `perf(images):`,
  …). commitlint checks them in a `commit-msg` hook and in CI.
- Pull request titles and descriptions are written in English.

## CSS

- One plain CSS file: `themes/laurannehery/assets/css/style.css`. No Sass, no
  other stylesheet.
- Target browsers: Baseline widely available (native nesting is fine).
- Stylelint (`stylelint-config-standard`) must pass: `make lint`.

## Assets

- Fonts are self-hosted in `themes/laurannehery/static/fonts/`; do not load
  fonts from Google Fonts or any other third-party host.
- Images are JPEG, quality 80, sRGB, at most 1672 px wide.
