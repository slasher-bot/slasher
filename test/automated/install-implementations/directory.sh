#!/bin/sh
# Usage:
#
#   test/automated/install-implementations/directory.sh
#
# Run from the repository root.
set -e

fail() {
  echo "$1"
  shift
  for line in "$@"; do echo "  $line"; done
  echo "1 failed, 0 aborted"
  exit 1
}

# Controls -------------------------------------------------------------------

project=$(mktemp -d)
home=$(mktemp -d)
trap 'rm -rf "$project" "$home"' EXIT
installer="$(pwd)/system/foundation/install.sh"
local_dir="$project/slasher/local"

control_record=2026-01-01T00-00-00Z-some-feature.md
mkdir -p "$local_dir/progressions"
printf '# Feature — Some feature\n' > "$local_dir/progressions/$control_record"

# Actuation ------------------------------------------------------------------

(cd "$project" && HOME="$home" sh "$installer" agents-md) > /dev/null

# Moves progressions/ to implementations/

[ -f "$local_dir/implementations/2026-01-01T00-00-00Z-some-feature.md" ] || fail "Moves progressions/ to implementations/" "found:" "$(ls "$local_dir")"

[ ! -e "$local_dir/progressions" ] || fail "Moves progressions/ to implementations/" "progressions/ is still present"

echo "0 failed, 0 aborted"
