#!/bin/sh
# Usage:
#
#   test/automated/compile-package-outside.sh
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

# Compile
#   A package outside the authoring source

# Controls -------------------------------------------------------------------

repository=$(pwd)

package=$(mktemp -d)
trap 'rm -rf "$package"' EXIT

mkdir -p "$package/source"

cat > "$package/source/some-cart-rule.md" <<'RULE'
# Some cart rule

1. some-cart-directive

---

Authored by Some Writer on Thu Jan 1 2026 at 00:00:00 PT
RULE

cat > "$package/source/some-receipt-rule.md" <<'RULE'
# Some receipt rule

**Trigger:** When some-receipt-act

1. some-receipt-directive
RULE

control_pre_loaded() {
  cat <<'RULES'
# Some cart rule

Source: system/ext/some-store/source/some-cart-rule.md

1. some-cart-directive
RULES
}

control_on_demand() {
  cat <<'RULES'
# Some receipt rule

Source: system/ext/some-store/source/some-receipt-rule.md

Trigger: When some-receipt-act

**Trigger:** When some-receipt-act

1. some-receipt-directive
RULES
}

# Actuation ------------------------------------------------------------------

(cd "$package" && "$repository/compile.sh" . system/ext/some-store)

# Writes the pre-loaded rules, each with the path it installs at ---------------

pre_loaded=$(cat "$package/rules-pre-loaded.md" 2>/dev/null || true)
[ "$pre_loaded" = "$(control_pre_loaded)" ] || fail "Writes the pre-loaded rules, each with the path it installs at" "found:" "$pre_loaded"

# Writes the on-demand rules, each with the path it installs at ----------------

on_demand=$(cat "$package/rules-on-demand.md" 2>/dev/null || true)
[ "$on_demand" = "$(control_on_demand)" ] || fail "Writes the on-demand rules, each with the path it installs at" "found:" "$on_demand"

# Assembles no plugin in the package -------------------------------------------

[ ! -e "$package/.claude" ] || fail "Assembles no plugin in the package"

echo "0 failed, 0 aborted"
