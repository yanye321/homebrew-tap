#!/bin/bash
# 读 yanye321/notelet 最新已发布的 vX.Y.Z-macos Release，把版本与 sha256 写进 Casks/notelet.rb。
# 草稿不会出现在未登录可见的列表里，所以只有手动发布后才会更新。
set -euo pipefail
cd "$(dirname "$0")/.."

repo="yanye321/notelet"
tag=$(gh release list -R "$repo" --limit 20 --json tagName,isDraft \
    -q '[.[] | select((.isDraft | not) and (.tagName | test("^v[0-9.]+-macos$")))][0].tagName')
if [[ -z "$tag" ]]; then echo "no published macOS release"; exit 0; fi

version="${tag#v}"; version="${version%-macos}"
sha=$(gh release download "$tag" -R "$repo" -p '*.sha256' -O - | awk '{print $1}')
if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then echo "bad sha256: $sha" >&2; exit 1; fi

sed -i.bak -E "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"$sha\"/" Casks/notelet.rb
rm -f Casks/notelet.rb.bak
echo "cask -> $version $sha"
