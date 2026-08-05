# risk-scoring — standardized on uv + just (see py-service-template).

# list recipes
default:
    @just --list

# install dependencies into the uv-managed environment
install:
    uv sync

# run the test suite
test:
    uv run pytest

# lint
lint:
    uv run ruff check .

# run the service
run:
    uv run python -m risk

# remove caches and build artifacts
clean:
    find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
    rm -rf dist build .pytest_cache .ruff_cache
