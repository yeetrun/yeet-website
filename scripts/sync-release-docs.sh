#!/usr/bin/env bash
set -euo pipefail

release=${1:?expected a Yeet OS checkout}
tag=${2:?expected the stable release tag}
source_docs="$release/yeet/website/docs"

first_release() {
  awk '/^### / {print $2; exit}' "$1/changelog.mdx"
}

if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ || "v$(cat "$release/yeet/VERSION")" != "$tag" ||
      "$(first_release "$source_docs")" != "$tag" ]]; then
  echo "Release tag, VERSION and first changelog heading must agree" >&2
  exit 1
fi
current=$(first_release docs)
if [[ "$(printf '%s\n' "$current" "$tag" | sort -V | tail -1)" != "$tag" ]]; then
  echo "Refusing to roll back the manual from $current to $tag" >&2
  exit 1
fi
if [[ ! -s "$source_docs/nav.json" || -n "$(find "$source_docs" -type l -print -quit)" ]]; then
  echo "Release manual must contain navigation and no symlinks" >&2
  exit 1
fi

rsync -rc --delete "$source_docs/" docs/
bash scripts/test-public-docs.sh
