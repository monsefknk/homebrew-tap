#!/bin/bash
# Points a formula at the latest release of its repo: url, version and sha256.
# Usage: scripts/bump.sh Juice
set -euo pipefail
repo=$1
name=$(echo "$repo" | tr '[:upper:]' '[:lower:]')
formula="Formula/$name.rb"
[ -f "$formula" ] || { echo "no $formula" >&2; exit 2; }
tag=$(gh release view -R "monsefknk/$repo" --json tagName -q .tagName)
url="https://github.com/monsefknk/$repo/releases/download/$tag/$name-macos-universal.tar.gz"
sum=$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)
sed -i '' -E "s|^  url \".*\"|  url \"$url\"|; s|^  version \".*\"|  version \"${tag#v}\"|; s|^  sha256 \".*\"|  sha256 \"$sum\"|" "$formula"
echo "$formula → $tag"
