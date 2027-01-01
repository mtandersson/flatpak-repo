#!/usr/bin/env bash
set -euo pipefail
export GNUPGHOME=$(mktemp -d)
trap 'gpgconf --kill gpg-agent; rm -rf "$GNUPGHOME"' EXIT
printf '%s' "$FLATPAK_SIGNING_KEY" | gpg --batch --import
unset FLATPAK_SIGNING_KEY
key=$(gpg --show-keys --with-colons signing.asc | awk -F: '$1=="fpr"{print $10;exit}')
mkdir -p site
ostree init --repo=site/repo --mode=archive-z2
for game in Palace Solgame; do
  flatpak build-import-bundle --no-update-summary --gpg-sign="$key" site/repo "$game-x86_64.flatpak"
  ostree rev-parse --repo=site/repo "app/io.github.mtandersson.$game/x86_64/stable"
done
test "$(ostree refs --repo=site/repo | wc -l)" = 2
flatpak build-update-repo --gpg-sign="$key" --title="Palace and Solgame" site/repo
cat >site/games.flatpakrepo <<REPO
[Flatpak Repo]
Title=Palace and Solgame
Url=https://mtandersson.github.io/flatpak-repo/repo/
GPGKey=$(gpg --export "$key" | base64 -w0)
REPO
cp releases site/releases.tsv
touch site/.nojekyll
