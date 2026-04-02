#!/bin/bash
# Auto-apply design system on project start
# Called by team-workflow orchestrator

STYLE="${1:-voltagent}"
PROJECT_PATH="${2:-.}"

SKILL_DIR="$(cd "$(dirname "$0")" && pwd)"
"$SKILL_DIR/apply-design.sh" "$STYLE" "$PROJECT_PATH"
