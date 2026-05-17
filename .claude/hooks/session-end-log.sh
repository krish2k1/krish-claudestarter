#!/usr/bin/env bash
# Append a session-end marker so we can tally sessions and bytes-changed per session later.
set -euo pipefail

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/sessions.jsonl"
mkdir -p "$LOG_DIR"

TS=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
printf '{"ts":"%s","event":"session_end"}\n' "$TS" >> "$LOG_FILE"

exit 0
