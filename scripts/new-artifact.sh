#!/usr/bin/env bash
# Allocate the next sequential ID for an artifact type and print the path.
# Usage:
#   scripts/new-artifact.sh req           → requirements/refined/REQ-007.md
#   scripts/new-artifact.sh raw           → requirements/intake/RAW-007.md
#   scripts/new-artifact.sh spec          → specs/product/SPEC-014.md
#   scripts/new-artifact.sh tspec         → specs/technical/TSPEC-014.md
#   scripts/new-artifact.sh dec           → decisions/DEC-0023.md
#   scripts/new-artifact.sh plan          → plans/PLAN-009.md
#   scripts/new-artifact.sh build         → logs/builds/BUILD-009.md
#   scripts/new-artifact.sh testplan      → qa/test-plans/TESTPLAN-009.md
#   scripts/new-artifact.sh qa            → qa/reports/QA-009.md
#   scripts/new-artifact.sh sec           → qa/reports/SEC-009.md
#   scripts/new-artifact.sh uatscen       → uat/scenarios/UATSCEN-005.md
#   scripts/new-artifact.sh uat           → uat/feedback/UAT-005.md
#   scripts/new-artifact.sh run           → deployment/runbooks/RUN-003.md
#   scripts/new-artifact.sh rel           → deployment/release-notes/REL-003.md

set -euo pipefail

KIND="${1:-}"
if [ -z "$KIND" ]; then
  echo "Usage: $0 <kind>" >&2
  echo "Kinds: req raw spec tspec dec plan build testplan qa sec uatscen uat run rel" >&2
  exit 1
fi

case "$KIND" in
  req)      DIR="requirements/refined"   ; PREFIX="REQ"      ; PAD=3 ;;
  raw)      DIR="requirements/intake"    ; PREFIX="RAW"      ; PAD=3 ;;
  spec)     DIR="specs/product"          ; PREFIX="SPEC"     ; PAD=3 ;;
  tspec)    DIR="specs/technical"        ; PREFIX="TSPEC"    ; PAD=3 ;;
  dec)      DIR="decisions"              ; PREFIX="DEC"      ; PAD=4 ;;
  plan)     DIR="plans"                  ; PREFIX="PLAN"     ; PAD=3 ;;
  build)    DIR="logs/builds"            ; PREFIX="BUILD"    ; PAD=3 ;;
  testplan) DIR="qa/test-plans"          ; PREFIX="TESTPLAN" ; PAD=3 ;;
  qa)       DIR="qa/reports"             ; PREFIX="QA"       ; PAD=3 ;;
  sec)      DIR="qa/reports"             ; PREFIX="SEC"      ; PAD=3 ;;
  uatscen)  DIR="uat/scenarios"          ; PREFIX="UATSCEN"  ; PAD=3 ;;
  uat)      DIR="uat/feedback"           ; PREFIX="UAT"      ; PAD=3 ;;
  run)      DIR="deployment/runbooks"    ; PREFIX="RUN"      ; PAD=3 ;;
  rel)      DIR="deployment/release-notes"; PREFIX="REL"     ; PAD=3 ;;
  *)        echo "Unknown kind: $KIND" >&2 ; exit 1 ;;
esac

mkdir -p "$DIR"

# Find highest existing N for prefix
LAST=$(ls "$DIR" 2>/dev/null | grep -oE "^${PREFIX}-[0-9]+\.md$" | sed -E "s/^${PREFIX}-([0-9]+)\.md/\1/" | sort -n | tail -n1 || true)

if [ -z "$LAST" ]; then
  NEXT=1
else
  NEXT=$((10#$LAST + 1))
fi

PADDED=$(printf "%0${PAD}d" "$NEXT")
PATH_OUT="$DIR/${PREFIX}-${PADDED}.md"

# Don't create the file — just print the path. The agent owns content.
echo "$PATH_OUT"
