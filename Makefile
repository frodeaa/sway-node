PNPM ?= pnpm -s

.DEFAULT_GOAL := help

.PHONY: help
help: ## Show this help
	@echo "Usage: make <target> [VAR=value ...]"
	@echo
	@echo "Targets:"
	@grep -hE '^[a-zA-Z0-9_-]+:.*## ' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*## "} {printf "  %-20s %s\n", $$1, $$2}'

# Usage: make bump-version [BUMP=patch|minor|major]
BUMP ?= patch
.PHONY: bump-version
bump-version: ## Bump version in package.json [BUMP=patch|minor|major]
	@$(PNPM) version $(BUMP) --no-git-tag-version --no-git-checks

MODULE = $(shell jq -r .name package.json)
RELEASE_VERSION = $(shell jq -r .version package.json)
RELEASE_TAG = v$(RELEASE_VERSION)
PRERELEASE = $(findstring -,$(RELEASE_VERSION))
NPM_REGISTRY = https://registry.npmjs.org
GITHUB_API = https://api.github.com/repos/$(shell jq -r .repository.url package.json | sed -E 's#^.*github\.com[:/]##; s#\.git$$##')
GH_CURL = curl --silent --show-error --oauth2-bearer "$$GITHUB_TOKEN" \
	-H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28"

# npm versions are immutable, so skip a version that is already on npm. This
# lets a release be re-run when creating the GitHub release failed.
.PHONY: publish
publish: ## Publish package.json version to npm if not yet published (CI)
	@set -eu; \
	status=$$(curl --silent --show-error -o /dev/null -w '%{http_code}' "$(NPM_REGISTRY)/$(MODULE)/$(RELEASE_VERSION)"); \
	case "$$status" in \
		200) echo "$(MODULE)@$(RELEASE_VERSION) is already on npm, skipping publish."; exit 0 ;; \
		404) ;; \
		*) echo "Unexpected HTTP $$status when checking npm for $(MODULE)@$(RELEASE_VERSION)" >&2; exit 1 ;; \
	esac; \
	npm publish --registry "$(NPM_REGISTRY)" --tag $(if $(PRERELEASE),next,latest)

# Release the version in package.json unless tag v<version> already exists:
.PHONY: release
release: ## Release package.json version if not yet tagged (CI)
	@set -eu; \
	: "$${GITHUB_TOKEN:?GITHUB_TOKEN must be set}"; \
	status=$$($(GH_CURL) -o /dev/null -w '%{http_code}' "$(GITHUB_API)/git/ref/tags/$(RELEASE_TAG)"); \
	case "$$status" in \
		200) echo "$(RELEASE_TAG) is already released, nothing to do."; exit 0 ;; \
		404) ;; \
		*) echo "Unexpected HTTP $$status when checking for tag $(RELEASE_TAG)" >&2; exit 1 ;; \
	esac; \
	echo "Releasing $(RELEASE_TAG)"; \
	$(MAKE) --no-print-directory publish; \
	response=$$(jq -n --arg tag "$(RELEASE_TAG)" --arg sha "$$(git rev-parse HEAD)" \
		--argjson pre $(if $(PRERELEASE),true,false) \
		'{tag_name: $$tag, target_commitish: $$sha, name: $$tag, prerelease: $$pre, generate_release_notes: true}' \
	| $(GH_CURL) --fail-with-body -X POST "$(GITHUB_API)/releases" -d @-) \
		|| { echo "Creating release $(RELEASE_TAG) failed: $$response" >&2; exit 1; }; \
	echo "Created release: $$(echo "$$response" | jq -r .html_url)"
