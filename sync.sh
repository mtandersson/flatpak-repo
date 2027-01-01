#!/usr/bin/env bash
set -euo pipefail
mkdir -p site
: > releases
for game in Palace Solgame; do
  repo=solgame
  if [[ $game == Palace ]]; then repo=palace-game; fi
  asset=$game-x86_64.flatpak
  gh api "repos/mtandersson/$repo/releases/latest" |
    jq -er --arg name "$asset" '.tag_name as $tag | .assets[] | select(.name==$name and .state=="uploaded") | [$name,$tag,.digest,.url] | @tsv' >>releases
done
if cmp -s releases site/releases.tsv && [[ ${FORCE:-false} != true ]]; then exit 0; fi
echo "changed=true" >> "${GITHUB_OUTPUT:-/dev/null}"
while read -r asset tag digest url; do
  [[ $digest =~ ^sha256:[a-f0-9]{64}$ && $url == https://api.github.com/repos/mtandersson/* ]]
  gh api -H 'Accept: application/octet-stream' "$url" > "$asset"
  echo "${digest#sha256:}  $asset" | sha256sum -c -
done < releases
