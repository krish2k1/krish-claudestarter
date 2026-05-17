#!/usr/bin/env bash
# Quick visual snapshot of artifacts across stages. Useful at start of a session
# or in a terminal outside Claude. /status inside Claude does a richer version.
set -euo pipefail

count() {
  local dir="$1"
  local pattern="$2"
  if [ -d "$dir" ]; then
    ls "$dir" 2>/dev/null | grep -cE "$pattern" || true
  else
    echo 0
  fi
}

echo "=== Framework status ==="
printf "%-30s %s\n" "Requirements (refined):"   "$(count requirements/refined '^REQ-')"
printf "%-30s %s\n" "Specs (product):"          "$(count specs/product       '^SPEC-')"
printf "%-30s %s\n" "Specs (technical):"        "$(count specs/technical     '^TSPEC-')"
printf "%-30s %s\n" "Decisions:"                "$(count decisions           '^DEC-')"
printf "%-30s %s\n" "Plans:"                    "$(count plans               '^PLAN-')"
printf "%-30s %s\n" "Build logs:"               "$(count logs/builds         '^BUILD-')"
printf "%-30s %s\n" "QA reports:"               "$(count qa/reports          '^QA-')"
printf "%-30s %s\n" "Security reports:"         "$(count qa/reports          '^SEC-')"
printf "%-30s %s\n" "UAT reports:"              "$(count uat/feedback        '^UAT-')"
printf "%-30s %s\n" "Release notes:"            "$(count deployment/release-notes '^REL-')"
echo
if [ -f logs/sessions.jsonl ]; then
  lines=$(wc -l < logs/sessions.jsonl | tr -d ' ')
  echo "Logged events: $lines"
fi
