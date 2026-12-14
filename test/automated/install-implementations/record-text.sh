#!/bin/sh
# Usage:
#
#   test/automated/install-implementations/record-text.sh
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

mkdir -p "$local_dir/progressions" "$local_dir/logs/loops"
cat > "$local_dir/progressions/2026-01-01T00-00-00Z-some-work.md" <<'RECORD'
# Progression — Some work

**Tags:** [progression] [some-topic]

- **State:** Active
- **Progression branch:** `progression/some-work`

The record names `slasher/local/progressions/2026-01-01T00-00-00Z-some-work.md`.
The progression carries the work.
RECORD
control_loop="$local_dir/logs/loops/2026-01-01T00-00-00Z-some-work.md"
printf 'The record is in progressions/.\n' > "$control_loop"

# Actuation ------------------------------------------------------------------

(cd "$project" && HOME="$home" sh "$installer" agents-md) > /dev/null

record="$local_dir/implementations/2026-01-01T00-00-00Z-some-work.md"

# Changes the Progression branch line to Implementation branch, and keeps the branch's name

grep -qx -- '- \*\*Implementation branch:\*\* `progression/some-work`' "$record" || fail "Changes the Progression branch line to Implementation branch, and keeps the branch's name" "found:" "$(cat "$record")"

# Changes the Progression title to Implementation

grep -qx '# Implementation — Some work' "$record" || fail "Changes the Progression title to Implementation" "found:" "$(cat "$record")"

# Changes the progression tag to implementation, and keeps the other tags

grep -qx '\*\*Tags:\*\* \[implementation\] \[some-topic\]' "$record" || fail "Changes the progression tag to implementation, and keeps the other tags" "found:" "$(cat "$record")"

# Changes the paths to implementations/

grep -qx 'The record names `slasher/local/implementations/2026-01-01T00-00-00Z-some-work.md`.' "$record" || fail "Changes the paths to implementations/" "found:" "$(cat "$record")"

grep -qx 'The record is in implementations/.' "$control_loop" || fail "Changes the paths to implementations/" "found:" "$(cat "$control_loop")"

# Leaves the prose as written

grep -qx 'The progression carries the work.' "$record" || fail "Leaves the prose as written" "found:" "$(cat "$record")"

echo "0 failed, 0 aborted"
