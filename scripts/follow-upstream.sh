#!/usr/bin/env bash
# Move upstream/ to the newest release of the Proton app, commit and tag it.
# Prints the tag it made, or nothing when there is nothing to release. The
# caller pushes; .github/workflows/follow-upstream.yml runs this every day.
#
# Usage: scripts/follow-upstream.sh <tag of upstream's latest release>
set -euo pipefail

latest="${1:-}"
if [[ ! $latest =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "usage: ${0##*/} vX.Y.Z (got '$latest')" >&2
  exit 2
fi
cd "$(dirname "$(readlink -f "$0")")/.."

upstream_version() {
  sed -n 's/^version = "\([^"]*\)"/\1/p' upstream/Cargo.toml | head -n1
}

if git ls-remote --exit-code --tags origin "refs/tags/$latest" >/dev/null; then
  echo "$latest is tagged here already" >&2
  exit 0
fi
newest="$(printf '%s\n' "v$(upstream_version)" "$latest" | sort -V | tail -n1)"
if [[ $newest != "$latest" ]]; then
  echo "upstream/ is at v$(upstream_version), newer than $latest" >&2
  exit 1
fi

git -C upstream fetch -q --depth=1 origin "refs/tags/$latest:refs/tags/$latest"
git -C upstream checkout -q "$latest"
if [[ "v$(upstream_version)" != "$latest" ]]; then
  echo "upstream's $latest says it is $(upstream_version)" >&2
  exit 1
fi

git add upstream
git diff --cached --quiet || git commit -q -m "chore(release): ${latest#v}"
git tag "$latest"
echo "$latest"
