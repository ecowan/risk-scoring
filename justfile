# risk-scoring — development recipes
# List recipes: `just`

set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --list

install:
    uv sync --all-groups

test:
    uv run pytest tests/ -v

lint:
    uv run flake8 src/ tests/

run:
    uv run python -m risk

clean:
    find . -type d -name __pycache__ -exec rm -rf {} +
    rm -rf .pytest_cache .venv
