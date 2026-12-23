#!/bin/bash
set -e

sudo apt update && sudo apt upgrade -y

sudo add-apt-repository ppa:deadsnakes/ppa

# sudo apt install software-properties-common -y

# https://github.com/pyenv/pyenv/wiki#suggested-build-environment
sudo apt install build-essential libssl-dev zlib1g-dev \
  libbz2-dev libreadline-dev libsqlite3-dev curl \
  libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev

sudo apt install -y python3.15

sudo apt install -y \
  python3.15-dev \
  python3.15-minimal \
  python3.15-venv \
  python3-pip

# Install pip via PyPA's recommended way rather than the outdated apt repos
# See: https://pip.pypa.io/en/stable/installation/
curl -SsL https://bootstrap.pypa.io/get-pip.py -o ./get-pip.py && python3.15 get-pip.py && rm get-pip.py

# To use Python 3.15 as the default python3, run commands:
sudo update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.15 1
sudo update-alternatives --config python3

cd /usr/bin

sudo ln -sf python3.15 python
sudo ln -sf pydoc3.15 pydoc3
sudo ln -sf pygettext3.15 pygettext3
sudo ln -sf x86_64-linux-gnu-python3.15-config python3.15-config
sudo ln -sf x86_64-linux-gnu-python3.15-config x86_64-linux-gnu-python3-config
sudo ln -sf python3.15-config python3-config

cd -

echo "python version: $(python --version)"
echo "python3 version: $(python3 --version)"

python3.15 -m pip install -U setuptools virtualenvwrapper
