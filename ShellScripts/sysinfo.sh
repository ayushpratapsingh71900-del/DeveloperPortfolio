#!/usr/bin/env bash
# Author: Ayush Pratap Singh
set -eo pipefail

roll_number=$ROLL_NO
if [[ -z "$roll_number" ]]; then
  read -r -p "Enter your roll number: " roll_number
fi
if [[ -z "$roll_number" ]]; then
  printf 'Error: roll number is required.\n' >&2
  exit 2
fi

cpu_model=$(awk -F: '/model name/ { sub(/^[[:space:]]+/, "", $2); print $2; exit }' /proc/cpuinfo 2>/dev/null || true)
if [[ -z "$cpu_model" ]]; then
  cpu_model="Unavailable"
fi
cpu_cores=$(getconf _NPROCESSORS_ONLN 2>/dev/null || awk '/^processor/ { count++ } END { print count+0 }' /proc/cpuinfo)
memory_summary=$(free -h | awk '/^Mem:/ { printf "Total: %s | Used: %s", $2, $3 }')

printf '%s\n' '========================================'
printf '%s\n' 'System Information Report'
printf 'Name: Ayush Pratap Singh\n'
printf 'Roll No: %s\n' "$roll_number"
printf 'Date: %s\n' "$(date)"
printf '%s\n' '----------------------------------------'
printf 'CPU model: %s\n' "$cpu_model"
printf 'CPU cores: %s\n' "$cpu_cores"
printf 'Memory: %s\n' "$memory_summary"
printf '%s\n' '----------------------------------------'
printf '%s\n' 'Top 3 processes by CPU:'
ps -eo pid,comm,%cpu --sort=-%cpu | awk 'NR == 1 || NR <= 4'
printf '%s\n' '========================================'
printf '%s\n' 'Report generated successfully.'
