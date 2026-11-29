#!/usr/bin/env bash
set -euo pipefail

# Prefer the CPU package sensor when exposed; otherwise use the first thermal zone.
temp=""
for hwmon in /sys/class/hwmon/hwmon*/; do
  [[ -r "${hwmon}name" ]] || continue
  name=$(<"${hwmon}name")
  case "$name" in
    k10temp|coretemp)
      for input in "${hwmon}temp1_input" "${hwmon}"temp*_input; do
        if [[ -r "$input" ]]; then
          raw=$(<"$input")
          if [[ "$raw" =~ ^[0-9]+$ ]]; then
            temp=$((raw / 1000))
            break 2
          fi
        fi
      done
      ;;
  esac
done

if [[ -z "$temp" ]]; then
  for input in /sys/class/thermal/thermal_zone*/temp; do
    [[ -r "$input" ]] || continue
    raw=$(<"$input")
    if [[ "$raw" =~ ^[0-9]+$ ]]; then
      temp=$((raw / 1000))
      break
    fi
  done
fi

if [[ -n "$temp" ]]; then
  printf '{"text":"󰔏  %s°C","tooltip":"CPU / thermal sensor: %s°C"}\n' "$temp" "$temp"
else
  printf '{"text":"󰔏  --°C","tooltip":"No readable thermal sensor found"}\n'
fi
