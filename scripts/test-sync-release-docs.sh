#!/usr/bin/env bash
set -euo pipefail

site=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
mkdir -p docs release/yeet/website/docs
ln -s "$site/scripts" scripts
manual=release/yeet/website/docs
echo '### v1.0.9' > docs/changelog.mdx
echo 'Old page' > docs/obsolete.mdx
echo '{}' > "$manual/nav.json"
echo '1.0.10' > release/yeet/VERSION
echo '### v1.0.10' > "$manual/changelog.mdx"
echo 'New page' > "$manual/new.mdx"

for attempt in 1 2; do
  bash scripts/sync-release-docs.sh release v1.0.10
  diff -ru "$manual" docs
done

cp -R docs published
expect_rejection() {
  if bash scripts/sync-release-docs.sh release "$1"; then
    echo "Unexpectedly accepted $1" >&2
    exit 1
  fi
  diff -ru published docs
}

# A newer version without matching notes and a valid older release must
# both leave the published manual intact.
echo '1.0.11' > release/yeet/VERSION
expect_rejection v1.0.11
echo '1.0.9' > release/yeet/VERSION
echo '### v1.0.9' > "$manual/changelog.mdx"
expect_rejection v1.0.9
