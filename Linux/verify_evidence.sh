#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

require_file() {
  [[ -s "$REPO_ROOT/$1" ]] || fail "missing or empty file: $1"
}

require_file "Linux/system_profile.md"
require_file "Linux/commands_output.txt"
require_file "Linux/binary_conversion.md"

grep -Eiq 'Operating System.*Ubuntu' "$REPO_ROOT/Linux/system_profile.md" || fail "Ubuntu OS entry missing from system profile"
grep -Eiq 'CPU Information' "$REPO_ROOT/Linux/system_profile.md" || fail "CPU section missing from system profile"
grep -Eiq 'Memory Information' "$REPO_ROOT/Linux/system_profile.md" || fail "memory section missing from system profile"
grep -Eiq 'Storage Information' "$REPO_ROOT/Linux/system_profile.md" || fail "storage section missing from system profile"
grep -Eq '^Mem:' "$REPO_ROOT/Linux/commands_output.txt" || fail "memory command output missing"
grep -Eq '^Filesystem[[:space:]]+Size' "$REPO_ROOT/Linux/commands_output.txt" || fail "filesystem command output missing"
grep -Eq '75 = 1001011' "$REPO_ROOT/Linux/binary_conversion.md" || fail "decimal-to-binary example missing"
grep -Eq '= 53' "$REPO_ROOT/Linux/binary_conversion.md" || fail "binary-to-decimal result missing"

printf 'PASS: Linux profile, captured output, and binary notes are present and readable.\n'
