#!/usr/bin/env bash
# Run Claude Code on Amazon Bedrock (the Nuvepro "AWS account with Claude" lab), side by side with the
# OpenRouter setup the class uses. Nothing is installed or saved: it only sets environment variables for
# this one run and keeps its own config folder, so plain `claude` keeps working as before.
#
# Before running, put the lab's keys in this terminal only (they are never written to disk):
#   read -rp  'accessId: '  AWS_ACCESS_KEY_ID
#   read -rsp 'accessKey: ' AWS_SECRET_ACCESS_KEY; echo
#   export AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY
#
# Usage:  ./claude-bedrock.sh            interactive (then /status shows Amazon Bedrock)
#         ./claude-bedrock.sh -p "..."   one-shot prompt
set -euo pipefail

: "${AWS_ACCESS_KEY_ID:?Paste the lab accessId first (see the top of this script)}"
: "${AWS_SECRET_ACCESS_KEY:?Paste the lab accessKey first (see the top of this script)}"

# The lab's permissions allow the US inference profile only; the global profile is denied.
MODEL="${BEDROCK_MODEL:-us.anthropic.claude-sonnet-4-6}"

# Switch the provider: Bedrock on, OpenRouter off (for this process only).
unset ANTHROPIC_BASE_URL ANTHROPIC_AUTH_TOKEN ANTHROPIC_API_KEY
export CLAUDE_CODE_USE_BEDROCK=1
export AWS_REGION="${AWS_REGION:-us-east-1}"

# Pin every model alias to the allowed model, so helpers never ask for one the lab blocks.
export ANTHROPIC_MODEL="$MODEL"
export ANTHROPIC_DEFAULT_OPUS_MODEL="$MODEL"
export ANTHROPIC_DEFAULT_SONNET_MODEL="$MODEL"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="$MODEL"

# Own settings folder: the OpenRouter settings in ~/.claude are not read or changed.
export CLAUDE_CONFIG_DIR="${CLAUDE_CONFIG_DIR_BEDROCK:-$HOME/.claude-bedrock}"
mkdir -p "$CLAUDE_CONFIG_DIR"

exec claude "$@"
