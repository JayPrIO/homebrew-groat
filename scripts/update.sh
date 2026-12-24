#!/bin/bash
# Points the casks at the newest Groat releases. A cask appears once its channel has a release.
#   groat        newest stable version   1.2.3
#   groat@beta   newest beta             1.2.3-beta.4
# RELEASES can name a saved GitHub API answer, for testing.
set -euo pipefail
cd "$(dirname "$0")/.."; number='(0|[1-9][0-9]*)'; base="$number\\.$number\\.$number"
if [ -n "${RELEASES:-}" ]; then json="$(cat "$RELEASES")"; else
  auth=(); [ -z "${GH_TOKEN:-}" ] || auth=(-H "Authorization: Bearer $GH_TOKEN")
  json="$(curl -fsSL --retry 3 ${auth[@]+"${auth[@]}"} "https://api.github.com/repos/JayPrIO/groat-app/releases?per_page=100")"
fi

update() { # token, other token, version pattern, the same pattern for livecheck
  local version digest file="Casks/$1.rb"
  version="$(jq -r '.[] | select(.draft | not) | .tag_name' <<< "$json" | { grep -E "^$3\$" || true; } | sort -V | tail -1)"
  if [ -z "$version" ]; then echo "$1: no release yet"; return; fi
  digest="$(jq -r --arg v "$version" '.[] | select(.tag_name == $v) | .assets[] | select(.name == "Groat-\($v).dmg") | .digest // ""' <<< "$json")"
  [[ "$digest" =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "$1: release $version has no usable installer" >&2; return 1; }
  sed -e "s/@TOKEN@/$1/" -e "s/@OTHER@/$2/" -e "s/@VERSION@/$version/" -e "s/@SHA256@/${digest#sha256:}/" -e "s/@REGEX@/$4/" scripts/cask.rb.template > "$file"
  echo "$1: $version"
}
mkdir -p Casks
update groat groat@beta "$base" '\\d+(?:\\.\\d+)+'
update groat@beta groat "$base-beta\\.$number" '\\d+(?:\\.\\d+)+-beta\\.\\d+'
