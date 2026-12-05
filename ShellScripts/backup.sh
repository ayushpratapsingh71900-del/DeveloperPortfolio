#!/usr/bin/env bash
# Author: Ayush Pratap Singh
set -eo pipefail

backup_root="$HOME/DeveloperPortfolio_Backups"
log_file="$backup_root/backup.log"
timestamp=$(date '+%Y-%m-%d %H:%M:%S')
archive_stamp=$(date '+%Y-%m-%d_%H-%M-%S')
mkdir -p "$backup_root"

write_log() {
  printf '%s | %s\n' "$timestamp" "$1" >> "$log_file"
}

if [[ $# -ne 1 ]]; then
  printf 'Usage: ./backup.sh <folder>\n' >&2
  write_log 'FAILURE | invalid number of arguments'
  exit 2
fi

source_input=$1
if [[ ! -d "$source_input" ]]; then
  printf 'Error: folder does not exist: %s\n' "$source_input" >&2
  write_log "FAILURE | missing folder: $source_input"
  exit 2
fi

source_dir=$(cd -- "$source_input" && pwd -P)
if [[ "$source_dir" == "/" ]]; then
  printf 'Error: refusing to archive the filesystem root.\n' >&2
  write_log 'FAILURE | refused filesystem root'
  exit 2
fi
case "$backup_root" in
  "$source_dir"|"$source_dir"/*)
    printf 'Error: backup location is inside the source folder.\n' >&2
    write_log "FAILURE | backup location inside source: $source_dir"
    exit 2
    ;;
esac

archive="$backup_root/backup_$archive_stamp.tar.gz"
if [[ -e "$archive" ]]; then
  printf 'Error: an archive for this timestamp already exists; try again in one second.\n' >&2
  write_log "FAILURE | archive already exists: $archive"
  exit 1
fi

source_name=$(basename -- "$source_dir")
source_parent=$(dirname -- "$source_dir")
if ! tar -czf "$archive" -C "$source_parent" -- "$source_name"; then
  rm -f -- "$archive"
  printf 'Error: archive creation failed.\n' >&2
  write_log "FAILURE | could not create archive: $archive"
  exit 1
fi

archive_size=$(du -h -- "$archive" | awk '{ print $1 }')
printf 'Backup created successfully: %s\n' "$archive"
printf 'Archive size: %s\n' "$archive_size"
write_log "SUCCESS | $archive | $archive_size"
