#!/usr/bin/env bash
# Builds the viewership report: daily covers the last day in data/views.csv, weekly the last seven days.
set -euo pipefail
type="${1:?usage: build-report.sh <daily|weekly>}"
case "$type" in
  daily) days=1 ;;
  weekly) days=7 ;;
  *) echo "Unknown report type: $type" >&2; exit 1 ;;
esac
echo "Building $type report"
last_days=$(tail -n +2 data/views.csv | cut -d, -f1 | sort -u | tail -n "$days")
total=$(tail -n +2 data/views.csv | grep -F -f <(echo "$last_days") | awk -F, '{s += $3} END {print s}')
title="$(tr '[:lower:]' '[:upper:]' <<< "${type:0:1}")${type:1}"
{
  echo "# $title viewership report"
  echo ""
  echo "- days covered: $days"
  echo "- minutes watched: $total"
} > report.md
cat report.md
