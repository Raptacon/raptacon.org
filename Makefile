.PHONY: all install audit dev dev-stop clean build format format-check test check-personal-data check-secrets check-workflows ci deploy

# No usage data sent to Astro or Cloudflare from local runs or CI.
export ASTRO_TELEMETRY_DISABLED = 1
export WRANGLER_SEND_METRICS = false

# Local: format, then everything CI runs.
all: format ci

install:
	npm ci

# Registry signatures and provenance for every installed package, then known
# vulnerabilities.
audit:
	npm run --silent audit

# Dev server on http://localhost:4321; it keeps running in the background.
dev:
	npm run dev

dev-stop:
	-npm run --silent dev:stop

# Stop the dev server, then remove build output. Keeps node_modules.
clean: dev-stop
	rm -rf dist .astro .wrangler

build:
	npm run build

format:
	npm run format

format-check:
	npm run format:check

test:
	npm test

# Real people's data never goes in this public repo.
check-personal-data:
	npm run --silent check:personal-data

# Scans the whole git history and the working tree for keys, tokens and
# passwords. Needs gitleaks (brew install gitleaks).
check-secrets:
	@command -v gitleaks >/dev/null || { echo "gitleaks not found: brew install gitleaks"; exit 1; }
	gitleaks git --redact --no-banner .
	gitleaks dir --redact --no-banner .

# Security lint for the GitHub Actions workflows and Dependabot config.
# Needs zizmor (brew install zizmor).
check-workflows:
	@command -v zizmor >/dev/null || { echo "zizmor not found: brew install zizmor"; exit 1; }
	zizmor --offline .

ci: audit format-check test check-personal-data check-secrets check-workflows build

# Upload dist/ to Cloudflare Pages (project raptacon-org). CI runs this after
# every check passes; it needs CLOUDFLARE_API_TOKEN, CLOUDFLARE_ACCOUNT_ID and
# DEPLOY_BRANCH, and takes DEPLOY_COMMIT (the commit the build came from).
# DEPLOY_BRANCH=main is production; any other branch is a preview at
# <branch>.raptacon-org.pages.dev. The branch and commit are read as shell
# variables, never pasted into the command, so a branch name can't run anything.
deploy:
	@test -n "$$DEPLOY_BRANCH" || { echo "DEPLOY_BRANCH is not set"; exit 1; }
	npm run --silent deploy -- --branch "$$DEPLOY_BRANCH" $${DEPLOY_COMMIT:+--commit-hash "$$DEPLOY_COMMIT"}
