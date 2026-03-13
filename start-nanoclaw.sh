#!/usr/bin/env bash
# Start NanoClaw in the background (Windows/Git Bash fallback)
cd "$(dirname "$0")"

# Kill any existing instance (by process name and by port 3001)
pkill -f "node dist/index.js" 2>/dev/null || true
pkill -f "tsx src/index.ts" 2>/dev/null || true
# Windows: kill anything holding port 3001
netstat -ano 2>/dev/null | grep ":3001 " | awk '{print $5}' | sort -u | xargs -I{} taskkill //F //PID {} 2>/dev/null || true
sleep 2

echo "Starting NanoClaw..."
nohup node dist/index.js >> logs/nanoclaw.log 2>> logs/nanoclaw.error.log &
echo "NanoClaw started (PID $!). Logs: logs/nanoclaw.log"
