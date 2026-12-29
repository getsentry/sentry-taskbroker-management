.PHONY: reset install-dev tests typecheck lint build

reset:
	rm -rf .venv

install-dev:
	uv sync --locked
	uv run --locked pre-commit install --install-hooks

tests:
	uv run --locked pytest -vv tests

typecheck:
	uv run --locked mypy --strict sentry_taskbroker_management
	uv run --locked mypy --strict tests

lint:
	uv run --locked black --config=pyproject.toml sentry_taskbroker_management
	uv run --locked flake8 sentry_taskbroker_management
	uv run --locked isort sentry_taskbroker_management

build:
	uv build --wheel
