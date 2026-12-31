#!/usr/bin/env bash
# Usage: ./logs.sh <run-id> [out-dir]   Downloads and decrypts a run's logs.
set -euo pipefail
run=$1
out=${2:-$HOME/.cache/cnccraft-ci/$run}
key=${CNCCRAFT_CI_KEY:-$HOME/.config/cnccraft-ci/logs-key.pem}
umask 077
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gh run download "$run" --dir "$tmp"
for f in "$tmp"/*/logs.p7m; do
  dir=$out/$(basename "$(dirname "$f")")
  mkdir -p "$dir"
  openssl smime -decrypt -binary -inform DER -inkey "$key" -in "$f" |
    tar -xzf - -C "$dir" --strip-components=1
done
echo "$out"
