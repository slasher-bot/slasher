#!/bin/sh
# Usage:
#
#   test/automated/load-rules-ext-package.sh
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

# Load rules
#   A package under ext/

# Controls -------------------------------------------------------------------

project=$(mktemp -d)
trap 'rm -rf "$project"' EXIT

mkdir -p "$project/system/foundation" "$project/system/ext/some-store" "$project/local"
cp system/foundation/load-rules.sh "$project/system/foundation/"
cp system/foundation/local-directory.sh system/foundation/read-project-setting.sh "$project/system/foundation/"

echo some-foundation-rules > "$project/system/foundation/rules-pre-loaded.md"
echo some-store-rules > "$project/system/ext/some-store/rules-pre-loaded.md"
echo some-store-vocabulary > "$project/system/ext/some-store/vocabulary.md"

cat > "$project/system/ext/some-store/rules-on-demand.md" <<'RULES'
# Some receipt rule

Source: system/ext/some-store/source/some-receipt-rule.md

Trigger: When some-receipt-act

1. some-receipt-directive
RULES

control_output() {
  cat <<'OUTPUT'
===== FILE: system/foundation/rules-pre-loaded.md =====

some-foundation-rules

===== FILE: system/ext/some-store/rules-pre-loaded.md =====

some-store-rules

===== ON DEMAND: system/ext/some-store/rules-on-demand.md =====

- When some-receipt-act, run: system/foundation/load-rules.sh some-receipt-rule

===== FILE: system/ext/some-store/vocabulary.md =====

some-store-vocabulary
OUTPUT
}

control_rule() {
  cat <<'RULE'
# Some receipt rule

Source: system/ext/some-store/source/some-receipt-rule.md

Trigger: When some-receipt-act

1. some-receipt-directive
RULE
}

control_deactivated() {
  cat <<'OUTPUT'
===== FILE: system/foundation/rules-pre-loaded.md =====

some-foundation-rules

===== DEACTIVATED: system/ext/some-store =====

- Its rules are not printed. If the operator reactivates it, run: system/foundation/load-rules.sh --package ext/some-store
OUTPUT
}

control_package() {
  cat <<'OUTPUT'
===== FILE: system/ext/some-store/rules-pre-loaded.md =====

some-store-rules

===== ON DEMAND: system/ext/some-store/rules-on-demand.md =====

- When some-receipt-act, run: system/foundation/load-rules.sh some-receipt-rule

===== FILE: system/ext/some-store/vocabulary.md =====

some-store-vocabulary
OUTPUT
}

# Actuation ------------------------------------------------------------------

output=$(cd "$project" && system/foundation/load-rules.sh)
rule=$(cd "$project" && system/foundation/load-rules.sh some-receipt-rule)
package=$(cd "$project" && system/foundation/load-rules.sh --package ext/some-store)

cat > "$project/local/2026-01-01T00-00-00Z-some-package-set.md" <<'DECLARATION'
- **Package set:** some
- **Packages:** foundation
- **Inactive:** ext/some-store
DECLARATION

deactivated=$(cd "$project" && system/foundation/load-rules.sh)

# Prints the package's files, as it prints a package at the top level --------

[ "$output" = "$(control_output)" ] || fail "Prints the package's files, as it prints a package at the top level" "found:" "$output"

# Prints one of the package's rules by its name ---------------------------------

[ "$rule" = "$(control_rule)" ] || fail "Prints one of the package's rules by its name" "found:" "$rule"

# Prints the package alone, by its path under the system ------------------------

[ "$package" = "$(control_package)" ] || fail "Prints the package alone, by its path under the system" "found:" "$package"

# Names the deactivated package by its path under the system --------------------

[ "$deactivated" = "$(control_deactivated)" ] || fail "Names the deactivated package by its path under the system" "found:" "$deactivated"

echo "0 failed, 0 aborted"
