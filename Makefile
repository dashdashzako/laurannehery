HUGO_VERSION := 0.171.1
HUGO_IMAGE := ghcr.io/gohugoio/hugo:v$(HUGO_VERSION)
DOCKER_RUN := docker run --rm -v "$(CURDIR)":/project -u $(shell id -u):$(shell id -g)

# Hugo runs in Docker by default; use `make build HUGO=hugo` for a local install.
HUGO ?= $(DOCKER_RUN) $(HUGO_IMAGE)

# Node also runs in Docker by default; use `make lint NPM=npm` for a local install.
NODE_IMAGE := node:26-alpine
NPM ?= $(DOCKER_RUN) -w /project -e HOME=/tmp $(NODE_IMAGE) npm

.PHONY: build dev lint hooks

build:
	$(HUGO) build

dev:
	$(DOCKER_RUN) -it -p 1313:1313 $(HUGO_IMAGE) server --bind 0.0.0.0 --baseURL http://localhost:1313/

lint:
	$(NPM) ci
	$(NPM) run lint:css

# Install the git hooks (commitlint on commit-msg). The hook uses a local Node
# install when there is one, otherwise the Node Docker image.
hooks:
	$(NPM) ci
	git config core.hooksPath .husky
