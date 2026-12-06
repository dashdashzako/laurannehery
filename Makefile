HUGO_VERSION := 0.171.1
HUGO_IMAGE := ghcr.io/gohugoio/hugo:v$(HUGO_VERSION)
DOCKER_RUN := docker run --rm -v "$(CURDIR)":/project -u $(shell id -u):$(shell id -g)

# Hugo runs in Docker by default; use `make build HUGO=hugo` for a local install.
HUGO ?= $(DOCKER_RUN) $(HUGO_IMAGE)

.PHONY: build dev

build:
	$(HUGO) build

dev:
	$(DOCKER_RUN) -it -p 1313:1313 $(HUGO_IMAGE) server --bind 0.0.0.0 --baseURL http://localhost:1313/
