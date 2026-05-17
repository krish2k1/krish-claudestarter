#!/usr/bin/env bash
# Append a JSONL event whenever Claude writes/edits an artifact.
# Input: hook JSON on stdin. We only care about tool_input.file_path.
set -euo pipefail

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/sessions.jsonl"
mkdir -p "$LOG_DIR"

# Read the hook payload
PAYLOAD=$(cat)

FILE_PATH=$(echo "$PAYLOAD" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n1 | sed 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/' || true)
TOOL_NAME=$(echo "$PAYLOAD" | grep -o '"tool_name"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n1 | sed 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/' || true)

# Skip empty paths
if [ -z "${FILE_PATH:-}" ]; then
  exit 0
fi

# Classify which artifact category this touches
CATEGORY="other"
case "$FILE_PATH" in
  */context/*)      CATEGORY="context" ;;
  */requirements/*) CATEGORY="requirement" ;;
  */specs/*)        CATEGORY="spec" ;;
  */decisions/*)    CATEGORY="decision" ;;
  */plans/*)        CATEGORY="plan" ;;
  */qa/*)           CATEGORY="qa" ;;
  */uat/*)          CATEGORY="uat" ;;
  */deployment/*)   CATEGORY="deployment" ;;
  */logs/*)         exit 0 ;; # don't log writes to the log itself
esac

TS=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
REL_PATH=${FILE_PATH#"$(pwd)/"}

# Append as one JSON line. Use printf to avoid escape issues.
printf '{"ts":"%s","tool":"%s","category":"%s","path":"%s"}\n' \
  "$TS" "${TOOL_NAME:-unknown}" "$CATEGORY" "$REL_PATH" >> "$LOG_FILE"

exit 0
