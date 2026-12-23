#!/bin/bash
# Install GitHub CLI (gh) extensions. Add one line to the list to install another.
# Needs gh installed and authenticated (gh auth login).
# Not using set -e: .aliases-ubuntu sources this script, and set -e would close the shell on a failure.

extensions=(
  GitHubSecurityLab/gh-secure  # Enable security features on a repository, https://github.com/GitHubSecurityLab/gh-secure
)

if ! command -v gh &> /dev/null; then
  echo "ERROR: gh not installed"
else
  installed="$(gh extension list)"
  for ext in "${extensions[@]}"; do
    if echo "${installed}" | grep -qF "${ext}"; then
      echo "INFO: ${ext} already installed"
    else
      echo "INFO: Installing ${ext}"
      gh extension install "${ext}"
    fi
  done
fi
