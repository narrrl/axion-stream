#!/usr/bin/env bash
# Publish axion-stream-bin to its AUR repository.
#
# Usage: aur/push.sh                    MESSAGE="..." aur/push.sh
set -euo pipefail

pkg=axion-stream-bin
cd "$(dirname "$(readlink -f "$0")")"

workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT

# A fresh clone every time: the AUR repository, not this checkout, is what the
# commit history has to build on.
git -c init.defaultBranch=master clone -q "ssh://aur@aur.archlinux.org/$pkg.git" "$workdir/$pkg"
install -m644 "$pkg/PKGBUILD" "$pkg/.SRCINFO" "$pkg/.gitignore" "$pkg/LICENSE" "$workdir/$pkg/"

git -C "$workdir/$pkg" add -f PKGBUILD .SRCINFO .gitignore LICENSE
if git -C "$workdir/$pkg" diff --cached --quiet; then
  echo "$pkg: no changes"
  exit 0
fi

version="$(sed -n 's/^\tpkgver = //p' "$pkg/.SRCINFO" | head -n1)"
git -C "$workdir/$pkg" commit -q -m "${MESSAGE:-Update to $version}"
git -C "$workdir/$pkg" push -q origin HEAD:master
echo "$pkg: pushed ${MESSAGE:-$version}"
