#!/usr/bin/env bash
#
# setup-prod.sh - Production deployment setup using Docker
# Usage: ./setup-prod.sh [profile]
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
PROFILE="${1:-minimal}"

# Module profiles
case "$PROFILE" in
    service)
        MODULES="base_setup,mail,contacts,portal,product,sales_team,account,crm,project,project_timesheet,analytic,sale"
        ;;
    product)
        MODULES="base_setup,mail,contacts,portal,product,sales_team,account,crm,stock,sale_stock,delivery,purchase"
        ;;
    retail)
        MODULES="base_setup,mail,contacts,portal,product,account,stock,point_of_sale,barcodes"
        ;;
    gas-store)
        MODULES="base_setup,mail,contacts,portal,product,sales_team,account,crm,stock,point_of_sale,barcodes,sale_stock"
        ;;
    minimal)
        MODULES="base_setup,mail,contacts,portal,product,sales_team,account"
        ;;
    *)
        echo -e "${RED}Error: Unknown profile '$PROFILE'${NC}"
        echo "Available: service, product, retail, gas-store, minimal"
        exit 1
        ;;
esac

echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Odoo Small Business - Production Setup              ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}Configuration:${NC}"
echo "  Profile: $PROFILE"
echo "  Modules: $MODULES"
echo ""

# Check prerequisites
echo -e "${YELLOW}► Checking prerequisites...${NC}"

if ! command -v docker &> /dev/null; then
    echo -e "${RED}Error: Docker is not installed${NC}"
    echo "Install Docker from: https://docs.docker.com/get-docker/"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}Error: docker-compose is not installed${NC}"
    echo "Install docker-compose from: https://docs.docker.com/compose/install/"
    exit 1
fi

echo -e "${GREEN}  ✓ Docker installed${NC}"

# Create necessary directories
echo -e "${YELLOW}► Creating directories...${NC}"
mkdir -p addons-custom etc data logs backups
echo -e "${GREEN}  ✓ Directories created${NC}"

# Generate secure passwords
echo -e "${YELLOW}► Generating secure passwords...${NC}"
DB_PASSWORD=$(openssl rand -base64 32 | tr -d "=+/" | cut -c1-25)
ADMIN_PASSWORD=$(openssl rand -base64 32 | tr -d "=+/" | cut -c1-25)

echo "DB_PASSWORD=$DB_PASSWORD" > .env
echo "ADMIN_PASSWORD=$ADMIN_PASSWORD" >> .env
echo "DB_NAME=odoo_smallbiz" >> .env
echo "MODULES=$MODULES" >> .env

echo -e "${GREEN}  ✓ Passwords generated${NC}"

# Create .env file for docker-compose
cat > .env << ENVFILE
DB_PASSWORD=$DB_PASSWORD
ADMIN_PASSWORD=$ADMIN_PASSWORD
DB_NAME=odoo_smallbiz
MODULES=$MODULES
ENVFILE

echo -e "${YELLOW}► Saving credentials to .env file...${NC}"
echo -e "${GREEN}  ✓ Credentials saved${NC}"

# Pull latest images
echo -e "${YELLOW}► Pulling Docker images...${NC}"
docker-compose pull
echo -e "${GREEN}  ✓ Images downloaded${NC}"

# Start services
echo -e "${YELLOW}► Starting services...${NC}"
docker-compose up -d

# Wait for database to be ready
echo -e "${YELLOW}► Waiting for database to be ready...${NC}"
for i in {1..30}; do
    if docker exec odoo_db pg_isready -U odoo &> /dev/null; then
        echo -e "${GREEN}  ✓ Database ready${NC}"
        break
    fi
    sleep 1
done

# Wait for Odoo to start
echo -e "${YELLOW}► Waiting for Odoo to start...${NC}"
sleep 30

# Check if Odoo is running
if curl -s http://localhost:8069 > /dev/null; then
    echo -e "${GREEN}  ✓ Odoo is running${NC}"
else
    echo -e "${RED}Error: Odoo failed to start${NC}"
    docker-compose logs
    exit 1
fi

echo ""
echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     ✓ Production Setup Complete!                     ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}Access your Odoo instance:${NC}"
echo "  URL:       ${YELLOW}http://localhost:8069${NC}"
echo ""
echo -e "${GREEN}Login credentials:${NC}"
echo "  Email:     ${YELLOW}admin${NC}"
echo "  Password:  ${YELLOW}$ADMIN_PASSWORD${NC}"
echo ""
echo -e "${GREEN}Important:${NC}"
echo "  ⚠ Credentials saved in .env file - keep it secure!"
echo "  ⚠ Backup .env file in a safe location"
echo ""
echo -e "${GREEN}Useful commands:${NC}"
echo "  View logs:        docker-compose logs -f"
echo "  Stop services:    docker-compose down"
echo "  Start services:   docker-compose up -d"
echo "  Restart:          docker-compose restart"
echo "  Database backup:  ./backup.sh"
echo ""
