#!/bin/bash
# SessionStart hook: installs OmniRoute (AI router CLI) in Claude Code cloud sessions.
set -euo pipefail

# Only run in remote (cloud) sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

# Global tools: install only what is missing
if ! command -v omniroute >/dev/null 2>&1; then
  npm install -g omniroute
fi
