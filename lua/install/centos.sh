#!/usr/bin/env bash

set -euo pipefail

NVIM_VERSION="0.12.6"
TS_VERSION="0.26.12"

# Check privileges
if [[ $EUID -ne 0 ]]; then
    echo "ERROR: Run this script as root."
    exit 1
fi

# Check architecture
if [[ $(uname -m) != "x86_64" ]]; then
    echo "ERROR: Unsupported architecture."
    exit 1
fi

# Enable CRB and EPEL repositories
dnf install -y dnf-plugins-core
dnf config-manager --set-enabled crb
dnf install -y epel-release
dnf makecache

# Install core dependencies
dnf install -y \
    git \
    curl \
    wget \
    tar \
    gzip \
    unzip \
    ca-certificates

# Install build tools
dnf install -y \
    gcc \
    gcc-c++ \
    make \
    cmake \
    glibc-devel \
    pkgconf-pkg-config

# Install search tools
dnf install -y \
    ripgrep \
    fd-find \
    findutils

# Install language runtimes
dnf install -y \
    python3 \
    python3-pip \
    nodejs \
    npm

# Create temporary directory
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Install Neovim
NVIM_URL="https://github.com/neovim/neovim/releases/download"

curl -fL --retry 3 \
    "${NVIM_URL}/v${NVIM_VERSION}/nvim-linux-x86_64.tar.gz" \
    -o "${TMP_DIR}/nvim.tar.gz"

NVIM_DIR="/opt/neovim-${NVIM_VERSION}"

mkdir -p "$NVIM_DIR"

tar -xzf "${TMP_DIR}/nvim.tar.gz" \
    -C "$NVIM_DIR" \
    --strip-components=1

ln -sfn "$NVIM_DIR" /opt/neovim
ln -sfn /opt/neovim/bin/nvim /usr/local/bin/nvim

# Install Tree-sitter CLI
TS_URL="https://github.com/tree-sitter/tree-sitter/releases/download"

curl -fL --retry 3 \
    "${TS_URL}/v${TS_VERSION}/tree-sitter-linux-x64.gz" \
    -o "${TMP_DIR}/tree-sitter.gz"

gzip -dc "${TMP_DIR}/tree-sitter.gz" \
    > "${TMP_DIR}/tree-sitter"

install -m 0755 \
    "${TMP_DIR}/tree-sitter" \
    /usr/local/bin/tree-sitter

# Display installed versions
echo
echo "Installed versions"
echo "------------------"

/usr/local/bin/nvim --version | head -n 1
tree-sitter --version
git --version
gcc --version | head -n 1
rg --version | head -n 1
fd --version
python3 --version
node --version
npm --version

# Installation LuaRocks (optional)
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager --set-enabled crb
sudo dnf install -y epel-release
sudo dnf makecache
sudo dnf install -y luarocks

sudo dnf install -y \
    lua \
    lua-devel \
    luajit \
    luajit-devel \
    luarocks \
    gcc \
    make \
    unzip


echo
echo "Installation completed."
    
