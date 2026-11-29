#!/usr/bin/env bash
set -euo pipefail

read -r total available < <(
  awk '/MemTotal:/ {t=$2} /MemAvailable:/ {a=$2} END {print t, a}' /proc/meminfo
)

used=$((total - available))
percent=$((used * 100 / total))
used_gb=$(awk -v n="$used" 'BEGIN {printf "%.1f", n/1048576}')
total_gb=$(awk -v n="$total" 'BEGIN {printf "%.1f", n/1048576}')

printf '{"text":"󰍛  %s%%","tooltip":"Memory: %s / %s GiB (%s%%)"}\n' \
  "$percent" "$used_gb" "$total_gb" "$percent"
