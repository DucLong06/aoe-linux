#!/usr/bin/env bash
# make-dist.sh: write the files the self-update channel (aoe-linux update) reads.
#   VERSION            the number from the VERSION="..." line of aoe-linux
#   aoe-linux.sha256   sha256sum of aoe-linux ("<hash>  aoe-linux")
# Run it after every change to aoe-linux, and commit the three files together.
set -euo pipefail

cd "$(dirname "$(readlink -f "$0")")/.."

[ -f aoe-linux ] || { echo "make-dist: aoe-linux not found in $PWD" >&2; exit 1; }
bash -n aoe-linux || { echo "make-dist: aoe-linux does not pass bash -n" >&2; exit 1; }

ver=$(sed -n 's/^VERSION="\(.*\)"$/\1/p' aoe-linux | head -1)
[[ "$ver" =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "make-dist: no valid VERSION= line in aoe-linux (got '$ver')" >&2; exit 1; }

printf '%s\n' "$ver" >VERSION
sha256sum aoe-linux >aoe-linux.sha256
sha256sum -c --quiet aoe-linux.sha256

echo "VERSION:          $ver"
echo "aoe-linux.sha256: $(cut -d' ' -f1 aoe-linux.sha256)"
