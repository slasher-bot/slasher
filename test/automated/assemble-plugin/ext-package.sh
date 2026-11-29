#!/bin/sh
# Usage:
#
#   test/automated/assemble-plugin/ext-package.sh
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

# Assemble plugin
#   A package under ext/

# Controls -------------------------------------------------------------------

directory=$(mktemp -d)
trap 'rm -rf "$directory"' EXIT

project="$directory/some-project"
system="$project/slasher/system"
mkdir -p "$system/foundation/plugin" "$project/slasher/local"
cp system/foundation/assemble-plugin.sh "$system/foundation/"
cp system/foundation/local-directory.sh system/foundation/read-project-setting.sh "$system/foundation/"

skill() {
  mkdir -p "$system/$1/skills/$2"
  echo "some skill" > "$system/$1/skills/$2/SKILL.md"
}

skill ext/some-store some-receipt
skill ext/some-payments some-payment

cat > "$project/slasher/local/2026-01-01T00-00-00Z-some-package-set.md" <<'DECLARATION'
- **Package set:** some
- **Packages:** foundation, ext/some-store
- **Inactive:** ext/some-payments
DECLARATION

# Actuation ------------------------------------------------------------------

(cd "$project" && slasher/system/foundation/assemble-plugin.sh)

# Takes the skill of an active package under ext/ -----------------------------

[ -f "$project/.claude/skills/slasher/skills/some-receipt/SKILL.md" ] || fail "Takes the skill of an active package under ext/"

# Leaves out the skill of a deactivated package under ext/ ---------------------

[ ! -e "$project/.claude/skills/slasher/skills/some-payment" ] || fail "Leaves out the skill of a deactivated package under ext/"

echo "0 failed, 0 aborted"
