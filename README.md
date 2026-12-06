# laurannehery

Sources of [www.laurannehery.fr](https://www.laurannehery.fr).

## Development

[Docker](https://www.docker.com/) is the only requirement: Hugo runs from its
official image (`ghcr.io/gohugoio/hugo`), whose version is set in the
`Makefile`.

```sh
make dev    # serve the site with live reload on http://localhost:1313/
make build  # build the site into public/
make lint   # check the stylesheet with Stylelint
make hooks  # install the git hook that checks commit messages
```

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/)
(`feat: …`, `fix: …`, `perf(images): …`), checked by
[commitlint](https://commitlint.js.org/) with `@commitlint/config-conventional`:
in a `commit-msg` hook ([Husky](https://typicode.github.io/husky/)) after
`make hooks`, and in CI on every pull request. The hook runs through Docker
when Node is not installed.

The whole stylesheet lives in `themes/laurannehery/assets/css/style.css`:
plain CSS, no preprocessor. It targets
[Baseline widely available](https://web.dev/baseline) browsers, so native CSS
nesting is fine. [Stylelint](https://stylelint.io/) checks it against
`stylelint-config-standard`, locally with `make lint` and in CI on every push.

Fonts (Roboto and Merriweather, latin subset, from
[Fontsource](https://fontsource.org/)) are self-hosted in
`themes/laurannehery/static/fonts/` under the SIL Open Font License. Only the
styles the site uses are included.

To use a local [Hugo](https://gohugo.io/) or Node install instead of Docker:
`make build HUGO=hugo`, `make lint NPM=npm`.

When bumping Hugo, update `HUGO_VERSION` in the `Makefile` and `hugo-version`
in `.github/workflows/gh-pages.yml`.
