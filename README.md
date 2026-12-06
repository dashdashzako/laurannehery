# laurannehery

Sources of [www.laurannehery.fr](https://www.laurannehery.fr).

## Development

[Docker](https://www.docker.com/) is the only requirement: Hugo runs from its
official image (`ghcr.io/gohugoio/hugo`), whose version is set in the
`Makefile`.

```sh
make dev    # serve the site with live reload on http://localhost:1313/
make build  # build the site into public/
```

To use a local [Hugo](https://gohugo.io/) install instead of Docker:
`make build HUGO=hugo`.

When bumping Hugo, update `HUGO_VERSION` in the `Makefile` and `hugo-version`
in `.github/workflows/gh-pages.yml`.
