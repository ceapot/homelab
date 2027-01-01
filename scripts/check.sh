#!/usr/bin/env bash
set -u

cd "$(dirname "$0")/.."

status=0
run() {
  "$@" || status=1
}

run nix shell nixpkgs#yamllint --command yamllint --strict -c .yamllint.yaml apps/ bootstrap/ components/ talos/
run docker run --rm -v "$PWD:/github/workspace" -w /github/workspace -e HOME=/tmp \
  ghcr.io/home-operations/flate:0.7.3 test --path .github/flux-local

exit "$status"
