#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

SOURCE_DIR="$TEMP_DIR/project files"
BACKUP_DIR="$TEMP_DIR/backups"
mkdir -p -- "$SOURCE_DIR"
printf 'capstone backup smoke test\n' > "$SOURCE_DIR/notes.txt"

archive_path="$(bash "$REPO_ROOT/ShellScripts/backup_project.sh" "$SOURCE_DIR" "$BACKUP_DIR")"
[[ -s "$archive_path" ]] || { printf 'FAIL: expected a non-empty archive.\n' >&2; exit 1; }
tar -tzf "$archive_path" | grep -Fxq 'project files/notes.txt' || {
  printf 'FAIL: archive does not contain the source file.\n' >&2
  exit 1
}

if bash "$REPO_ROOT/ShellScripts/backup_project.sh" "$SOURCE_DIR" "$SOURCE_DIR/nested-backups" >/dev/null 2>&1; then
  printf 'FAIL: backup inside the source tree should be rejected.\n' >&2
  exit 1
fi
[[ ! -e "$SOURCE_DIR/nested-backups" ]] || {
  printf 'FAIL: rejected destination should not create a directory in the source tree.\n' >&2
  exit 1
}

if bash "$REPO_ROOT/ShellScripts/backup_project.sh" >/dev/null 2>&1; then
  printf 'FAIL: missing arguments should be rejected.\n' >&2
  exit 1
fi

printf 'PASS: backup archive contents and safety checks.\n'
