#!/bin/sh
# Usage:
#
#   test/automated/assemble-plugin/shortcuts.sh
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
#   Shortcuts

# Controls -------------------------------------------------------------------

directory=$(mktemp -d)
trap 'rm -rf "$directory"' EXIT

project="$directory/some-project"
system="$project/slasher/system"
mkdir -p "$system/foundation/plugin" "$project/slasher/local"
cp system/foundation/assemble-plugin.sh "$system/foundation/"
cp system/foundation/local-directory.sh system/foundation/read-project-setting.sh "$system/foundation/"

cat > "$system/foundation/plugin/shortcuts.md" <<'TABLE'
| Shortcut | Command | Does |
|---|---|---|
| `/sc` | `/some-cart` | Some cart |
TABLE

printf 'some-receipt\nsome-payment\n' > "$system/foundation/plugin/help-order"

skill() {
  mkdir -p "$system/$1/skills/$2"
  echo "some skill" > "$system/$1/skills/$2/SKILL.md"
  echo "$3" > "$system/$1/skills/$2/shortcut-rows.md"
}

skill some-store some-receipt-total '| `/srt` | `/some-receipt total` | Some receipt total |'
skill some-store some-receipt '| `/sr` | `/some-receipt` | Some receipt |'
skill ext/some-payments some-payment '| `/sp` | `/some-payment` | Some payment |'
skill some-refunds some-refund '| `/sf` | `/some-refund` | Some refund |'

cat > "$project/slasher/local/2026-01-01T00-00-00Z-some-package-set.md" <<'DECLARATION'
- **Package set:** some
- **Packages:** foundation, some-store, ext/some-payments
- **Inactive:** some-refunds
DECLARATION

control_table='| Shortcut | Command | Does |
|---|---|---|
| `/sc` | `/some-cart` | Some cart |
| `/sr` | `/some-receipt` | Some receipt |
| `/sp` | `/some-payment` | Some payment |
| `/srt` | `/some-receipt total` | Some receipt total |'

# Actuation ------------------------------------------------------------------

(cd "$project" && slasher/system/foundation/assemble-plugin.sh)

table=$(cat "$project/.claude/skills/slasher/shortcuts.md" 2>/dev/null || true)

# Joins the active packages' rows after foundation's, in the help's order -----

[ "$table" = "$control_table" ] || fail "Joins the active packages' rows after foundation's, in the help's order" "table:" "$table"

# Leaves out the rows of a deactivated package ---------------------------------

! printf '%s\n' "$table" | grep -q '/some-refund' || fail "Leaves out the rows of a deactivated package"

# Removes each skill's rows from the plugin ------------------------------------

[ -z "$(ls "$project"/.claude/skills/slasher/skills/*/shortcut-rows.md 2>/dev/null)" ] || fail "Removes each skill's rows from the plugin"

echo "0 failed, 0 aborted"
