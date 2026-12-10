#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
navigation_map=docs/rhoai-3-6-navigation.ditamap
archive=rhoai-3-6-dita.zip
mkdir -p out
work=$(mktemp -d "$PWD/out/.dita-release.XXXXXX")
trap 'rm -rf -- "$work"' EXIT

mapfile -d '' maps < <(find docs -type f -name '*.ditamap' -print0)
resources=()
for map in "${maps[@]}"; do
    if [[ "$map" != "$navigation_map" ]]; then
        resources+=(-r "$PWD/$map")
    fi
done

# Convert topics with org.lwdita and keep each topic in its own file.
dita -i "$navigation_map" -f dita -o "$work/dita" "${resources[@]}" \
    --build-step.mapref=no --build-step.chunk=no --build-step.maplink=no \
    --build-step.move-meta-entries=no --normalize-strip-keyref=no

# The normalized transtype writes only the root map. Copy the source map hierarchy
# into the bundle, with each Markdown topic reference pointing to its DITA output.
for map in "${maps[@]}"; do
    target="$work/dita/${map#docs/}"
    mkdir -p "$(dirname "$target")"
    xsltproc --nonet --novalid -o "$target" scripts/map-topic-refs.xsl "$map"
done

dita -i "$work/dita/${navigation_map#docs/}" -f validate
(cd "$work/dita" && zip -qr "$work/$archive" .)
mv -f "$work/$archive" "out/$archive"
printf 'Created out/%s\n' "$archive"
