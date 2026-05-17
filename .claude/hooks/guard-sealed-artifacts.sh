#!/usr/bin/env bash
# Block edits to artifacts marked `status: sealed` in their frontmatter.
# Sealed artifacts (approved specs, accepted decisions, signed UAT) must be
# superseded with a new version, not edited in place.
set -euo pipefail

PAYLOAD=$(cat)
FILE_PATH=$(echo "$PAYLOAD" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n1 | sed 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/' || true)

if [ -z "${FILE_PATH:-}" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Only check markdown artifacts under our managed dirs
case "$FILE_PATH" in
  */specs/*.md|*/decisions/*.md|*/plans/*.md|*/uat/*.md) ;;
  *) exit 0 ;;
esac

# Look for `status: sealed` in the first 20 lines (frontmatter)
if head -n 20 "$FILE_PATH" | grep -qE '^status:[[:space:]]+sealed[[:space:]]*$'; then
  echo "BLOCKED: $FILE_PATH is sealed. Create a superseding artifact instead of editing in place." >&2
  echo "         Use /decision to record why the previous version is being superseded." >&2
  exit 2
fi

exit 0
