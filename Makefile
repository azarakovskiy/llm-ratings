PY := python3

.PHONY: run test lint help

run: ## Serve the local web app (loads .env; forwards ARGS)
	set -a; . .env; set +a; $(PY) -m llmratings --web $(ARGS)

test: ## Run the test suite
	$(PY) -m unittest discover -s tests

lint: ## Run required Ruff checks
	@$(PY) -m ruff --version >/dev/null 2>&1 || { \
		printf '%s\n' 'Ruff is required. Install it with: $(PY) -m pip install -r requirements-dev.txt' >&2; \
		exit 1; \
	}
	$(PY) -m ruff check .

help: ## Show this help
	@grep -E '^[a-z]+:.*##' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "%-8s %s\n", $$1, $$2}'
