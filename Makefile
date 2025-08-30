.PHONY: help install dev test lint format clean build

help:  ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install:  ## Install the package
	uv sync

dev:  ## Install development dependencies
	uv sync --extra dev

test:  ## Run tests
	uv run pytest

lint:  ## Run linting
	uv run ruff check .
	uv run mypy src/

format:  ## Format code
	uv run black .
	uv run isort .
	uv run ruff check --fix .

clean:  ## Clean build artifacts
	rm -rf build/
	rm -rf dist/
	rm -rf *.egg-info/
	rm -rf .pytest_cache/
	rm -rf .coverage
	rm -rf htmlcov/

build:  ## Build the package
	uv build