#!/bin/bash
# run.sh - Stop, rebuild, and serve MkDocs documentation

set -e  # Exit on error

# Change to script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "📁 Working directory: $SCRIPT_DIR"
echo ""

# Allow port to be specified as first argument, default to 8000
PORT=${1:-8000}

echo "🛑 Stopping any running MkDocs servers..."

# Find and kill any process using the specified port (macOS/Linux compatible)
if [[ "$OSTYPE" == "darwin"* ]] || [[ "$OSTYPE" == "linux-gnu"* ]]; then
    PID=$(lsof -ti:$PORT 2>/dev/null || true)
    if [ ! -z "$PID" ]; then
        echo "   Found process $PID on port $PORT, stopping it..."
        kill -9 $PID 2>/dev/null || true
        sleep 1
    else
        echo "   No server running on port $PORT"
    fi
else
    # Windows
    PID=$(netstat -ano | grep ":$PORT" | grep "LISTENING" | awk '{print $5}' | head -n 1)
    if [ ! -z "$PID" ]; then
        echo "   Found process $PID on port $PORT, stopping it..."
        taskkill //PID $PID //F 2>/dev/null || true
        sleep 1
    else
        echo "   No server running on port $PORT"
    fi
fi

echo ""
echo "🧹 Cleaning old build..."
if [ -d "site" ]; then
    rm -rf site
    echo "   Removed site directory"
fi

echo ""
echo "🔨 Building documentation..."
python3 -m mkdocs build --clean

echo ""
echo "🚀 Starting MkDocs server with hot reload..."
echo ""
echo "📚 Documentation will be available at: http://127.0.0.1:$PORT/"
echo "🔄 Hot reload: Edit any .md file and save to see changes instantly"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

python3 -m mkdocs serve --dev-addr "127.0.0.1:$PORT" --dirtyreload

