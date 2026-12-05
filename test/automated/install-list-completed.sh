#!/bin/sh
# Usage:
#
#   test/automated/install-list-completed.sh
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
items_dir="$project/slasher/local/items"

# The text is read from a function rather than a heredoc inside $(…): macOS /bin/sh joins a line
# ending in a backslash to the next one there.
control_list_text() {
  cat <<'ITEM'
# Some list

**State:** Open
**Tags:** [list]

1. Some entry

## Done

1. Some other entry [Tue Dec 1 2026]
ITEM
}

control_other_item_text() {
  cat <<'ITEM'
# Some work

**State:** Open
**Tags:** [work]

## Done

Some text.
ITEM
}

control_list_name=2026-01-01T00-00-00Z-some-list.md
control_other_item_name=2026-01-01T00-00-01Z-some-work.md

mkdir -p "$items_dir"
control_list_text > "$items_dir/$control_list_name"
control_other_item_text > "$items_dir/$control_other_item_name"

# Actuation ------------------------------------------------------------------

(cd "$project" && HOME="$home" sh "$installer" agents-md) > /dev/null

# A list's Done section is named Completed -----------------------------------

list_text=$(cat "$items_dir/$control_list_name")
expected_list_text=$(control_list_text | sed 's/^## Done$/## Completed/')

[ "$list_text" = "$expected_list_text" ] || fail "A list's Done section is named Completed" "found:" "$list_text"

# An item that is not a list is not changed -----------------------------------

other_item_text=$(cat "$items_dir/$control_other_item_name")
expected_other_item_text=$(control_other_item_text)

[ "$other_item_text" = "$expected_other_item_text" ] || fail "An item that is not a list is not changed" "found:" "$other_item_text"

echo "0 failed, 0 aborted"
