.PHONY: all install audit dev dev-stop clean build format format-check test check-personal-data check-secrets check-workflows ci

# No usage data sent to Astro from local runs or CI.
export ASTRO_TELEMETRY_DISABLED = 1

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
	rm -rf dist .astro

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
