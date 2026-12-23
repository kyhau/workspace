# Copilot instructions

Repo layout, make targets, CI and skill triggers are in [AGENTS.md](../AGENTS.md). Read it first.

Workflow, Makefile, `.tool-versions`, YAML quoting and Dependabot rules come from the `repo-standards` and `dependabot-auto-merge` skills. They are not repeated here.

## General

- Keep instructions and documentation brief and actionable.
- Files: LF line endings (CRLF only for `.bat`/`.cmd`), final newline, no trailing whitespace, consistent indentation (never mixed).
- File names: lowercase with hyphens, using only `a-z`, `0-9`, `-`, `_`, `.`. Exceptions: Python `snake_case.py`, TypeScript components `PascalCase.tsx`.

## Aliases and shell

- Keep `.aliases-ubuntu` (Ubuntu/WSL) and `.aliases-macos` (macOS) in step when adding a shared alias.
- `.aliases-ubuntu` runs scripts with `. script.sh`. `.aliases-macos` uses `bash script.sh`.
- macOS uses BSD tools. Avoid GNU-only flags (`date -d`, `du --max-depth`, `readlink -f`) in `.aliases-macos` and `macos/`.

## Git

- Atomic commits with present-tense messages ("Add alias", not "Added alias"). Include the issue number when there is one (`Fixes #123`).
- Never commit build artifacts, dependencies (`node_modules/`, `.venv/`), IDE files, OS files (`.DS_Store`, `Thumbs.db`), or secrets.

## Security

- Keep secrets in environment variables, never in code.
- Pin dependency versions exactly.
