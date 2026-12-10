#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
build_dir=out/zensical
mkdir -p "$build_dir/overrides"
cp zensical-overrides/main.html "$build_dir/overrides/"

dita -i docs/rhoai-3-6-navigation.ditamap -f zensical -o "$build_dir" \
    -Dzensical.config=zensical.toml -Dzensical.directory-urls=no "$@"
