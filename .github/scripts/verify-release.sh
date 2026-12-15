#!/usr/bin/env bash
# verify-release.sh <project> <version>
#
# Before a sync's pull request is merged: check that what the formula points
# at is what the project's release workflow built.
#
# For every platform the project declares in projects.json and its formula
# carries, this downloads the release asset and requires
#
#   1. its sha256 to be the one in the formula, and
#   2. a build-provenance attestation for it, belonging to the project's
#      repository (`gh attestation verify --repo`) and signed by one of
#      SIGNERS (`--signer-workflow`), so the bytes were built by a known
#      workflow for that repository and not uploaded by hand.
#
# SIGNERS is the project's own .github/workflows/release.yml, or the shared
# reusable workflow rust-fs-core/.github/workflows/release-cli.yml: when a
# called workflow does the attesting, it is the one recorded as the signer.
# A project with a separate release stream can name its workflow filename
# in projects.json. Only that workflow in the project's repository is accepted
# for its releases.
#
# The formula must already declare <version>: run this on the sync's branch.
# A release made before its project attested its builds has no attestation
# and fails here; that is the answer, not a reason to skip the check.
#
# Needs gh (authenticated), jq and python3.
set -euo pipefail

project="${1:-}"
version="${2:-}"
[ -n "$project" ] && [ -n "$version" ] || { echo "usage: verify-release.sh <project> <version>" >&2; exit 2; }

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$root"

field() { jq -r --arg n "$project" --arg f "$1" '.[$n][$f] // empty' projects.json; }
repo="$(field repo)"
[ -n "$repo" ] || { echo "verify-release: $project is not in projects.json" >&2; exit 1; }
prefix="$(field tag_prefix)"
formula="$(field formula)"
asset_template="$(jq -r --arg n "$project" '.[$n].asset // "{name}-{version}-{platform}.tar.gz"' projects.json)"
platforms="$(jq -r --arg n "$project" '(.[$n].platforms // ["darwin-arm64","darwin-x86_64","linux-arm64","linux-x86_64"])[]' projects.json)"

declared="$(sed -nE '/^  version "/{s/^  version "([^"]+)".*/\1/p;q;}' "$formula")"
[ "$declared" = "$version" ] \
    || { echo "verify-release: $formula declares $declared, not $version" >&2; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
tag="${prefix}${version}"
shared_signer="antimatter-studios/rust-fs-core/.github/workflows/release-cli.yml"
signers=("$repo/.github/workflows/release.yml" "$shared_signer")
release_workflow="$(field release_workflow)"
if [ -n "$release_workflow" ]; then
    if [[ ! "$release_workflow" =~ ^[a-zA-Z0-9_-]+[.]ya?ml$ ]]; then
        echo "verify-release: invalid release workflow filename for $project" >&2
        exit 1
    fi
    signers=("$repo/.github/workflows/$release_workflow")
fi
fails=0
checked=0

for platform in $platforms; do
    grep -q -- "$platform" "$formula" || continue
    asset="${asset_template//\{name\}/$project}"
    asset="${asset//\{version\}/$version}"
    asset="${asset//\{platform\}/$platform}"

    # The sha256 stanza beside this platform's url, either side, as
    # set-sha256.py finds it.
    want="$(python3 - "$formula" "$platform" <<'PY'
import re, sys
lines = open(sys.argv[1]).read().split("\n")
i = next(i for i, l in enumerate(lines) if sys.argv[2] in l and "url " in l)
for step in (-1, 1):
    j = i + step
    # Past blank lines, as set-sha256.py goes: a cask separates its sha256 and
    # url stanzas with one, and brew style insists on it.
    while 0 <= j < len(lines) and not lines[j].strip():
        j += step
    m = re.search(r'sha256 "([0-9a-f]{64})"', lines[j]) if 0 <= j < len(lines) else None
    if m:
        print(m.group(1))
        break
PY
)"

    if ! gh release download "$tag" --repo "$repo" --pattern "$asset" --dir "$work" --clobber >/dev/null 2>&1; then
        echo "FAIL $asset: not attached to $repo $tag" >&2
        fails=$((fails + 1))
        continue
    fi
    got="$(shasum -a 256 "$work/$asset" | cut -d' ' -f1)"
    checked=$((checked + 1))
    if [ "$got" != "$want" ]; then
        echo "FAIL $asset: sha256 $got, formula says ${want:-nothing}" >&2
        fails=$((fails + 1))
    else
        echo "  ok  $asset sha256 matches $formula"
    fi

    signed_by=""
    : > "$work/attest.err"
    for signer in "${signers[@]}"; do
        if gh attestation verify "$work/$asset" --repo "$repo" \
            --signer-workflow "$signer" >/dev/null 2>>"$work/attest.err"; then
            signed_by="$signer"
            break
        fi
    done
    if [ -n "$signed_by" ]; then
        echo "  ok  $asset was built by $signed_by"
    else
        echo "FAIL $asset: no build-provenance attestation for $repo from ${signers[*]}:" >&2
        sed 's/^/       /' "$work/attest.err" >&2
        fails=$((fails + 1))
    fi
done

if [ "$checked" -eq 0 ]; then
    echo "verify-release: $formula carries none of $project's platforms" >&2
    exit 1
fi
if [ "$fails" -gt 0 ]; then
    echo "verify-release: $project $version: $fails problem(s); do not merge" >&2
    exit 1
fi
echo "verify-release: $project $version: every asset matches its formula and was built by a known release workflow"
