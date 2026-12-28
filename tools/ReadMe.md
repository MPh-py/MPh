## Developer tools

These are helper scripts for some dev tasks defined in the top-level
`justfile`, such as for running the test suite in a specific order. See the
doc-strings of the individual scripts for details.


### Local development

To use any of the dev tools, you should install the project locally from
source. It is recommended to use [UV] to manage the project, though installing
it via [Pip] remains possible as well.

Install UV globally on your machine, for example with `winget install
astral-sh.uv` on Windows, `curl -LsSf https://astral.sh/uv/install.sh | sh`
on Linux, and `brew install uv` on macOS. Then `git clone` this repository
and run `uv sync` in the project root folder. It will create a virtual
environment in the `.venv` folder with all dependencies installed in it, as
defined in `pyproject.toml`.

Alternatively, you may also install from source into an existing virtual
environment or even the global Python environment with `uv pip install --group
dev --editable .`. The `--editable` flag makes it so that all code changes take
immediate effect without re-installing the package.

When using Pip, follow the standard workflow: Create a virtual Python
environment with `python -m venv .venv`, activate it, and install the project
in it with `pip install --group dev --editable .`

Run dev tasks via the [Just] command runner, for example `uv run just test`.
List all dev tasks with `uv run just --list`.

[UV]:   https://docs.astral.sh/uv
[Pip]:  https://pip.pypa.io
[Just]: https://just.systems


### Releasing a new version

- Bump version number in `pyproject.toml`.
- Add release notes to `docs/releases.md`.
- Add dedicated commit for the version bump.
- Run tests:
  ```shell
  ❯ uv run just check
  ```
- Create pull request and merge.
- Check latest documentation build on Read-the-Docs.
- Fast-forward current documentation branches:
  ```shell
  ❯ git switch main
  ❯ git pull
  ❯ git branch --force stable
  ❯ git branch --force 1.4
  ❯ git push upstream stable
  ❯ git push upstream 1.4
  ```
- Publish to PyPI via GitHub Action.
- Create release on GitHub, tag it (like `v1.4.1`), add release notes.
