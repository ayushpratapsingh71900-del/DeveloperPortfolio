#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s SOURCE_DIRECTORY BACKUP_DIRECTORY\n' "${0##*/}" >&2
}

if [[ $# -ne 2 ]]; then
  usage
  exit 2
fi

source_input=$1
backup_input=$2

if [[ ! -d "$source_input" ]]; then
  printf 'Error: source directory does not exist: %s\n' "$source_input" >&2
  exit 2
fi

source_dir="$(cd -- "$source_input" && pwd -P)"
if [[ "$source_dir" == "/" ]]; then
  printf 'Error: refusing to archive the filesystem root.\n' >&2
  exit 2
fi

command -v realpath >/dev/null 2>&1 || {
  printf 'Error: realpath is required but was not found.\n' >&2
  exit 127
}
backup_dir="$(realpath -m -- "$backup_input")"

case "$backup_dir" in
  "$source_dir"|"$source_dir"/*)
    printf 'Error: backup directory must be outside the source directory.\n' >&2
    exit 2
    ;;
esac

command -v tar >/dev/null 2>&1 || {
  printf 'Error: tar is required but was not found.\n' >&2
  exit 127
}

if ! mkdir -p -- "$backup_dir"; then
  printf 'Error: could not create backup directory: %s\n' "$backup_dir" >&2
  exit 2
fi

source_name="${source_dir##*/}"
source_parent="${source_dir%/*}"
timestamp="$(date -u '+%Y%m%dT%H%M%SZ')"
archive="$backup_dir/${source_name}_backup_${timestamp}_$$.tar.gz"
partial_archive="$archive.partial"

cleanup() {
  [[ -z "${partial_archive:-}" ]] || rm -f -- "$partial_archive"
}
trap cleanup EXIT

if ! tar -czf "$partial_archive" -C "$source_parent" -- "$source_name"; then
  printf 'Error: archive creation failed.\n' >&2
  exit 1
fi

mv -- "$partial_archive" "$archive"
partial_archive=""
printf '%s\n' "$archive"
