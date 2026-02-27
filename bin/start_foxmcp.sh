#!/bin/bash

export MCP_PORT=${MCP_PORT:-8764}

set -eo pipefail

r=$(readlink -f "$(dirname "$(readlink -f $0)")"/..)
LOG_FILE="$r/logs/foxmcp.log"
mkdir -p "$r/logs"
mv "$LOG_FILE" "$LOG_FILE.1" 2>/dev/null || true

cd "$r/servers/foxmcp/server"

if [[ -z "$VIRTUAL_ENV" ]]; then
  if [[ ! -d .venv ]]; then
    echo "* creating virtual environment"
    uv venv
    source .venv/bin/activate
    echo "* installing dependencies"
    uv pip install -r requirements.txt
  else
    source .venv/bin/activate
  fi
fi

echo "* starting firefox mcp server on port $MCP_PORT"
exec uv run ./server.py --mcp-port $MCP_PORT >${LOG_FILE} 2>&1
