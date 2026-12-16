#!/usr/bin/env bash
# One-command local launcher for solution-advisor-quickstart.
#
#   ./demo.sh                     # start agent + tools + UI locally
#   ./demo.sh --model MODEL_NAME  # specify the model (default: qwen2.5:1.5b)
#
# Prerequisites: Python 3.12, an OpenAI-compatible model endpoint.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODEL="${2:-qwen2.5:1.5b}"
ENDPOINT="${LITELLM_API_BASE:-http://127.0.0.1:11434/v1}"

if ! command -v python3.12 &>/dev/null; then
  echo "Error: python3.12 not found. Install from python.org or your package manager."
  exit 1
fi

echo "solution-advisor — local mode"
echo "  Model: $MODEL at $ENDPOINT"
echo ""

if [ ! -d .venv ]; then
  echo "Creating virtual environment..."
  python3.12 -m venv .venv
fi
source .venv/bin/activate
pip install -q -r services/solution-agent/requirements.txt -c constraints.txt
pip install -q -r services/solution-tools/requirements.txt -c constraints.txt

export LITELLM_API_BASE="$ENDPOINT"
export ADVISOR_MODEL="$MODEL"
export MCP_SERVER_URL="http://localhost:8095"

echo "Starting (Ctrl+C stops)..."
echo "  UI:        http://127.0.0.1:8080"
echo "  Agent API: http://127.0.0.1:8082"
echo "  MCP tools: http://127.0.0.1:8095"
echo ""
python scripts/run-local.py
