#!/bin/bash
# 读 yanye321/notelet 最新已发布的 vX.Y.Z Release（要带 macOS dmg），把版本与 sha256 写进 Casks/notelet.rb。
# 草稿看不到，所以只有手动发布后才会更新。
set -euo pipefail
cd "$(dirname "$0")/.."

repo="yanye321/notelet"
tag=$(gh release list -R "$repo" --limit 20 --json tagName,isDraft,isPrerelease \
    -q '[.[] | select((.isDraft | not) and (.isPrerelease | not) and (.tagName | test("^v[0-9.]+$")))][0].tagName')
if [[ -z "$tag" ]]; then echo "no published release"; exit 0; fi

version="${tag#v}"
if ! gh release view "$tag" -R "$repo" --json assets -q '.assets[].name' | grep -qx "Notelet-$version-macos-arm64.dmg.sha256"; then
    echo "release $tag has no macOS dmg yet"
    exit 0
fi

sha=$(gh release download "$tag" -R "$repo" -p "Notelet-$version-macos-arm64.dmg.sha256" -O - | awk '{print $1}')
if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then echo "bad sha256: $sha" >&2; exit 1; fi

sed -i.bak -E "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"$sha\"/" Casks/notelet.rb
rm -f Casks/notelet.rb.bak
echo "cask -> $version $sha"
