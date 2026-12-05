#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
TEMP_DIR=$(mktemp -d)
trap 'rm -rf -- "$TEMP_DIR"' EXIT
export HOME="$TEMP_DIR/home"
export ROLL_NO="TEST-ROLL-NUMBER"
mkdir -p "$HOME" "$TEMP_DIR/project files"
printf 'capstone smoke test\n' > "$TEMP_DIR/project files/notes.txt"

report=$(bash "$REPO_ROOT/ShellScripts/sysinfo.sh")
grep -Fq 'Name: Ayush Pratap Singh' <<< "$report"
grep -Fq 'Roll No: TEST-ROLL-NUMBER' <<< "$report"
grep -Fq 'CPU model:' <<< "$report"
grep -Fq 'CPU cores:' <<< "$report"
grep -Fq 'Memory: Total:' <<< "$report"
grep -Fq 'Top 3 processes by CPU:' <<< "$report"
[[ $(tail -n 1 <<< "$report") == 'Report generated successfully.' ]]

backup_output=$(bash "$REPO_ROOT/ShellScripts/backup.sh" "$TEMP_DIR/project files")
grep -Fq 'Backup created successfully:' <<< "$backup_output"
grep -Fq 'Archive size:' <<< "$backup_output"
archive_path=$(sed -n 's/^Backup created successfully: //p' <<< "$backup_output")
[[ -s "$archive_path" ]]
[[ $(basename -- "$archive_path") =~ ^backup_[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{2}-[0-9]{2}-[0-9]{2}\.tar\.gz$ ]]
tar -tzf "$archive_path" | grep -Fxq 'project files/notes.txt'
grep -Fq 'SUCCESS' "$HOME/DeveloperPortfolio_Backups/backup.log"

if bash "$REPO_ROOT/ShellScripts/backup.sh" >/dev/null 2>&1; then
  printf 'FAIL: missing folder argument should be rejected.\n' >&2
  exit 1
fi
if bash "$REPO_ROOT/ShellScripts/backup.sh" "$TEMP_DIR/missing" >/dev/null 2>&1; then
  printf 'FAIL: missing source folder should be rejected.\n' >&2
  exit 1
fi
grep -Fq 'FAILURE' "$HOME/DeveloperPortfolio_Backups/backup.log"

printf 'PASS: system report and backup script checks.\n'
