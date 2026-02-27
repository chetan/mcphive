#!/bin/bash

set -eo pipefail

MCP_PORT=${MCP_PORT:-3009}

r=$(readlink -f "$(dirname "$(readlink -f $0)")"/..)
LOG_FILE="$r/logs/fetcher.log"
mkdir -p "$r/logs"
mv "$LOG_FILE" "$LOG_FILE.1" 2>/dev/null || true

echo "* starting fetcher mcp server on port $MCP_PORT"
exec bunx --bun @pixelcop/fetcher-mcp --log --transport=http --host=0.0.0.0 --port=${MCP_PORT} >${LOG_FILE} 2>&1
