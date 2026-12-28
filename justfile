# Configuration file for the Just command runner (https://just.systems)
#
# Show all available commands with `just --list`.


# Lint the code.
lint *ARGS:
    uv run ruff check {{ARGS}}


# Check type annotations.
types *ARGS:
    uv run basedpyright {{ARGS}}


# Run the test suite.
test *ARGS:
    uv run tools/run_tests.py {{ARGS}}


# Measure code coverage.
coverage *ARGS:
    uv run pytest --cov --cov-report=html --cov-report=term {{ARGS}}


# Render the documentation.
docs *ARGS:
    uv run sphinx-build --fail-on-warning docs build/docs


# Build the distribution wheel.
wheel:
    uv build --wheel --out-dir "build/wheel"


# Clean the repo.
clean:
    uv run tools/clean_repo.py


# Run all the checks: lint, types, docs, wheel, tests.
check: && lint types docs wheel test
