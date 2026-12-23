#!/bin/bash
set -e

app_list=(
  curl  # export PATH="$HOME/Applications/homebrew/opt/curl/bin:$PATH"
  dos2unix
  go
  jq
  nvm
  # openjdk # export PATH="$HOME/Applications/homebrew/opt/openjdk/bin:$PATH"

  ## python related
  uv
  # pyenv
  # readline  # for pyenv
  # xz  # for pyenv

  ## aws related
  awscli
  saml2aws

  ## git / github related
  # act
  git-lfs
  gh

  ## scanner
  # gitleaks
  # osv-scanner
  # snyk-cli
  trufflehog

  ## docker related
  # dive
  # docker  # Docker. For Docker Desktop, use cask_app_list.
  # lazydocker

  ## k8s related
  # helm
  # k9s
  # kops
  # krew
  # kubectl
  # kubectx
  # minikube
  # skaffold
)

cask_app_list=(
  grok-build-app  # Cursor (the cask was renamed from cursor)
  cursor-cli
  docker-desktop  # Docker Desktop (the cask was renamed from docker)
  github  # GitHub Desktop
  kiro-cli
  # lens
  visual-studio-code@insiders
  # windsurf  # Windsurf
)

# Install each formula with brew if brew has not installed it, otherwise upgrade it.
# Ask brew, not the shell: a command found on PATH may not come from brew (curl is
# provided by macOS), and `brew upgrade` fails for a package brew does not manage.
for app in "${app_list[@]}"; do
  if brew list --formula "$app" &> /dev/null; then
    brew upgrade "$app"
  else
    brew install "$app"
  fi
done

# Same for casks.
for app in "${cask_app_list[@]}"; do
  if brew list --cask "$app" &> /dev/null; then
    brew upgrade --cask "$app"
  else
    brew install --cask "$app"
  fi
done
