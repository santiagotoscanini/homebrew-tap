#!/usr/bin/env bash
# Move each cask to the newest stable release of its repository: the version
# and the sha256 of the disk image. Run daily by .github/workflows/bump.yml;
# by hand: scripts/bump.sh, then review `git diff`. Needs gh, curl, sha256sum.
#
# Prereleases never count (santree's beta channel stays in the app).
set -euo pipefail
cd "$(dirname "$0")/.."

# cask  repo  tag-regex (group 1 = version)  asset
casks=(
  "daedalus-agent daedalus-sh/daedalus ^agent-v([0-9]+\.[0-9]+\.[0-9]+)$ daedalus-agent-macos.dmg"
  "santree santree-ai/santree ^v([0-9]+\.[0-9]+\.[0-9]+)$ santree-macos.dmg"
)

for line in "${casks[@]}"; do
  read -r cask repo pattern asset <<<"$line"
  file="Casks/$cask.rb"
  tag="$(gh api "repos/$repo/releases?per_page=50" \
    --jq '.[] | select(.draft | not) | select(.prerelease | not) | .tag_name' |
    grep -E "$pattern" | sort -V | tail -n 1 || true)"
  [ -n "$tag" ] || { echo "$cask: no stable release found" >&2; continue; }
  version="$(sed -E "s/$pattern/\1/" <<<"$tag")"
  current="$(sed -nE 's/^  version "([^"]+)"$/\1/p' "$file")"
  if [ "$version" = "$current" ]; then
    echo "$cask: $current is the newest"
    continue
  fi
  # A release whose signing job has not run yet carries no disk image.
  tmp="$(mktemp)"
  if ! curl -fsSL -o "$tmp" "https://github.com/$repo/releases/download/$tag/$asset"; then
    echo "$cask: $tag has no $asset yet" >&2
    rm -f "$tmp"
    continue
  fi
  sha="$(sha256sum "$tmp" | cut -d' ' -f1)"
  rm -f "$tmp"
  sed -i -E "s/^  version \"[^\"]+\"$/  version \"$version\"/; s/^  sha256 \"[0-9a-f]{64}\"$/  sha256 \"$sha\"/" "$file"
  echo "$cask: $current → $version"
done
