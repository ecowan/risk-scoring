# risk-scoring task runner

install:
    uv sync --all-groups

test:
    uv run pytest tests/ -v

lint:
    uv run flake8 src/ tests/

run:
    uv run python -m risk

clean:
    find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
    rm -rf .pytest_cache
