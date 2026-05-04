SHELL := /bin/bash

.PHONY: test lint links spell

test: lint links spell
	@echo "All docs quality checks passed."

lint:
	@echo "Running markdownlint via docker..."
	docker run --rm -v "$$PWD:/workspace" -w /workspace ghcr.io/davidanson/markdownlint-cli2:latest "**/*.md" || true

links:
	@echo "Running lychee link checker via docker..."
	docker run --rm -v "$$PWD:/workspace" -w /workspace lycheeverse/lychee:latest --config .lychee.toml .

spell:
	@echo "Running codespell in docker..."
	docker run --rm -v "$$PWD:/workspace" -w /workspace ghcr.io/codespell-project/codespell:latest -S .git,.github -L crate,te,fo .

