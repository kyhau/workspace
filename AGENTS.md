# AGENTS.md

Personal workspace repo: dev-environment setup scripts, shell aliases, install scripts and notes for macOS, Windows/WSL and Ubuntu. See [README.md](README.md) for setup steps.

## Layout

| Path | Contents |
|------|----------|
| `.aliases-ubuntu` | Aliases for Ubuntu/WSL |
| `.aliases-macos` | Aliases for macOS |
| `.aliases-gh.yml` | `gh` CLI aliases, imported with `gh-aliases-reimport` |
| `.aliases-k8s`, `.aliases-python`, `.aliases-go` | Optional Kubernetes (helm, kubectl, skaffold), Python and Go aliases. Not sourced by the main alias files: source them from `~/.bashrc` or `~/.zshrc` only where needed |
| `macos/`, `ubuntu/`, `windows/` | Per-OS setup and maintenance scripts |
| `tools/` | Install and helper scripts (git, github, kubernetes, nodejs, sec, ...) |
| `scripts/` | General `sh` and `py` scripts |
| `quick-notes/` | Reference notes |

## Commands

Run `make help` to list targets. Python tooling targets, run from the repo root:

- `make install` - install black, flake8, yamllint
- `make format-python` - black, line length 99, on `tools/` and `scripts/`
- `make lint-python` - flake8 on `tools/` and `scripts/`
- `make lint-yaml` - yamllint on all YAML
- `make check-all` - all of the above. Run before committing.

## Conventions and standards

Coding standards, alias and shell conventions, and git rules are in [.github/copilot-instructions.md](.github/copilot-instructions.md). Read it before editing.

## Security and dependencies

CI runs Gitleaks and TruffleHog (`.github/workflows/secrets-scan.yml`). The pre-commit hook runs TruffleHog (`pre-commit install`).

Dependabot opens weekly pull requests. Patch and minor updates auto-merge once required checks pass. Major updates need manual review.

## Agent skills

Use personal, organisation and global skills when the task matches. Repo-specific triggers:

| Skill | When |
|-------|------|
| `repo-standards` | Editing `.github/workflows`, YAML, the Makefile, or tool versions |
| `dependabot-auto-merge` | Changing `.github/dependabot.yml` or the Dependabot auto-merge workflow |
| `context-maintenance` | Changing `AGENTS.md`, `CLAUDE.md`, Copilot instructions or Cursor rules |
