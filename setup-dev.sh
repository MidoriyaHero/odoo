#!/usr/bin/env bash
#
# setup-dev.sh - Quick development environment setup for Odoo Small Business
# Usage: ./setup-dev.sh [profile]
# Profiles: service, product, retail, minimal (default)
#

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
PYTHON_VERSION="${PYTHON_VERSION:-3.10}"
VENV_DIR="venv"
DB_NAME="${DB_NAME:-odoo_smallbiz}"
DB_USER="${DB_USER:-$(whoami)}"
PORT="${PORT:-8069}"

# Module profiles
declare -A PROFILES
PROFILES[service]="base_setup,mail,contacts,portal,product,sales_team,account,crm,project,project_timesheet,analytic,sale"
PROFILES[product]="base_setup,mail,contacts,portal,product,sales_team,account,crm,stock,sale_stock,delivery,purchase"
PROFILES[retail]="base_setup,mail,contacts,portal,product,account,stock,point_of_sale,barcodes"
PROFILES[gas-store]="base_setup,mail,contacts,portal,product,sales_team,account,crm,stock,point_of_sale,barcodes,sale_stock"
PROFILES[minimal]="base_setup,mail,contacts,portal,product,sales_team,account"

# Default profile
PROFILE="${1:-minimal}"

# Validate profile
if [[ ! -v "PROFILES[$PROFILE]" ]]; then
    echo -e "${RED}Error: Unknown profile '$PROFILE'${NC}"
    echo -e "${YELLOW}Available profiles: service, product, retail, gas-store, minimal${NC}"
    exit 1
fi

MODULES="${PROFILES[$PROFILE]}"

echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Odoo Small Business - Development Setup            ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}Configuration:${NC}"
echo "  Profile:     $PROFILE"
echo "  Modules:     $MODULES"
echo "  Database:    $DB_NAME"
echo "  Port:        $PORT"
echo "  Python:      $PYTHON_VERSION"
echo ""

# Check prerequisites
echo -e "${YELLOW}► Checking prerequisites...${NC}"

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}Error: Python 3 is not installed${NC}"
    echo "Install Python 3.10+ from https://www.python.org/"
    exit 1
fi

if ! command -v psql &> /dev/null; then
    echo -e "${YELLOW}Warning: PostgreSQL client not found${NC}"
    echo "Database operations may fail without PostgreSQL"
fi

echo -e "${GREEN}  ✓ Prerequisites OK${NC}"

# Create virtual environment
if [[ ! -d "$VENV_DIR" ]]; then
    echo -e "${YELLOW}► Creating virtual environment...${NC}"
    python3 -m venv "$VENV_DIR"
    echo -e "${GREEN}  ✓ Virtual environment created${NC}"
else
    echo -e "${GREEN}  ✓ Virtual environment exists${NC}"
fi

# Activate virtual environment
echo -e "${YELLOW}► Activating virtual environment...${NC}"
source "$VENV_DIR/bin/activate"

# Install/upgrade pip
echo -e "${YELLOW}► Upgrading pip...${NC}"
pip install --quiet --upgrade pip setuptools wheel
echo -e "${GREEN}  ✓ Pip upgraded${NC}"

# Install dependencies
if [[ -f "requirements.txt" ]]; then
    echo -e "${YELLOW}► Installing Python dependencies...${NC}"
    pip install --quiet -r requirements.txt
    echo -e "${GREEN}  ✓ Dependencies installed${NC}"
else
    echo -e "${RED}Error: requirements.txt not found${NC}"
    exit 1
fi

# Install development dependencies
echo -e "${YELLOW}► Installing development tools...${NC}"
pip install --quiet \
    pytest \
    pylint \
    black \
    isort \
    ipdb \
    ipython
echo -e "${GREEN}  ✓ Dev tools installed${NC}"

# Check database
echo -e "${YELLOW}► Checking database...${NC}"
if psql -lqt 2>/dev/null | cut -d \| -f 1 | grep -qw "$DB_NAME"; then
    echo -e "${YELLOW}  ⚠ Database '$DB_NAME' already exists${NC}"
    read -p "  Drop and recreate? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        dropdb "$DB_NAME"
        createdb "$DB_NAME"
        echo -e "${GREEN}  ✓ Database recreated${NC}"
    else
        echo -e "${YELLOW}  Using existing database${NC}"
    fi
else
    createdb "$DB_NAME"
    echo -e "${GREEN}  ✓ Database created${NC}"
fi

# Create necessary directories
echo -e "${YELLOW}► Creating data directories...${NC}"
mkdir -p data/filestore
mkdir -p addons-custom
echo -e "${GREEN}  ✓ Directories created${NC}"

# Initialize Odoo
echo -e "${YELLOW}► Initializing Odoo with profile: $PROFILE${NC}"

./odoo-bin \
    -d "$DB_NAME" \
    -i "$MODULES" \
    --addons-path=addons,addons-custom \
    --http-port="$PORT" \
    --without-demo=all \
    --stop-after-init

if [[ $? -eq 0 ]]; then
    echo -e "${GREEN}  ✓ Odoo initialized successfully${NC}"
else
    echo -e "${RED}Error: Odoo initialization failed${NC}"
    exit 1
fi

# Create admin password
ADMIN_PASSWORD="${ADMIN_PASSWORD:-admin}"
echo -e "${YELLOW}► Setting admin password...${NC}"
echo "admin_passwd = $ADMIN_PASSWORD" >> odoo.conf 2>/dev/null || true

echo ""
echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     ✓ Setup Complete!                                 ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}Next steps:${NC}"
echo "  1. Activate virtual environment:"
echo "     ${YELLOW}source $VENV_DIR/bin/activate${NC}"
echo ""
echo "  2. Start Odoo server:"
echo "     ${YELLOW}./run-dev.sh${NC}"
echo ""
echo "  3. Open browser:"
echo "     ${YELLOW}http://localhost:$PORT${NC}"
echo ""
echo "  4. Login credentials:"
echo "     Email:    ${YELLOW}admin${NC}"
echo "     Password: ${YELLOW}$ADMIN_PASSWORD${NC}"
echo ""
echo -e "${GREEN}Modules installed:${NC}"
echo "  $MODULES"
echo ""
