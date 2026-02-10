#!/bin/bash

set -e

AGENT_DIR="/Users/alexanderbjorneheim/OSC Agents/osc-engineering-review-agent"
cd "$AGENT_DIR"

# Enable auto memory
export CLAUDE_CODE_DISABLE_AUTO_MEMORY=0

# Timestamp
TIMESTAMP=$(date +"%Y-%m-%d")
LOG_FILE="logs/engineering-review-${TIMESTAMP}.log"

echo "[$(date)] Starting Engineering Review Agent..." | tee "$LOG_FILE"

# Run Claude in pipe mode with allowed tools (plain Bash, not Bash(pattern) to avoid hangs)
claude -p \
  --model sonnet \
  --allowedTools "Bash,Read,Write,Glob,Grep,WebSearch" \
  -i CLAUDE.md \
  -i progress.md \
  <<EOF | tee -a "$LOG_FILE"

You are the OSC Engineering Review Agent. Today is ${TIMESTAMP}.

Your mission:
1. Analyze GitHub Actions at https://github.com/Eyevinn/osaas-app/actions (past 7 days)
2. Research latest best practices from GitHub, Anthropic, OpenAI (2026)
3. Compare Engineering Team against best practices
4. Create GitHub issues (ER-{n}) for HIGH/CRITICAL findings (max 5)
5. Generate weekly report and Slack summary
6. Update progress.md

Follow all phases in CLAUDE.md. Use parallel tool calls for web searches and GitHub API queries.

BEGIN.
EOF

echo "[$(date)] Engineering Review Agent completed." | tee -a "$LOG_FILE"
