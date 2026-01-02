#!/usr/bin/env bash
#
# run-dev.sh - Start Odoo development server
#

set -e

# Configuration
VENV_DIR="venv"
DB_NAME="${DB_NAME:-odoo_smallbiz}"
PORT="${PORT:-8069}"
LOG_LEVEL="${LOG_LEVEL:-debug}"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check if virtual environment exists
if [[ ! -d "$VENV_DIR" ]]; then
    echo -e "${YELLOW}Virtual environment not found. Run setup-dev.sh first${NC}"
    exit 1
fi

# Activate virtual environment
source "$VENV_DIR/bin/activate"

echo -e "${BLUE}► Starting Odoo development server...${NC}"
echo "  Database: $DB_NAME"
echo "  Port: $PORT"
echo "  Log level: $LOG_LEVEL"
echo ""

# Start Odoo
./odoo-bin \
    -d "$DB_NAME" \
    --addons-path=addons,addons-custom \
    --http-port="$PORT" \
    --log-level="$LOG_LEVEL" \
    --dev=reload,qweb,werkzeug,xml
