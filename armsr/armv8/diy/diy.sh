#!/bin/bash

set -e

# Clone packages
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman --single-branch --depth=1 feeds/luci/applications/luci-app-podman

# Add nikki feed
if ! grep -qE '^src-git[[:space:]]+nikki[[:space:]]' feeds.conf.default; then
    echo "src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main" >> feeds.conf.default
fi

# Add Vantage theme feed
echo "src-git vantage https://github.com/anothaDev/luci-theme-vantage.git;main" >> feeds.conf.default

# Adjust packages
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

# Clean packages
rm -rf clone
