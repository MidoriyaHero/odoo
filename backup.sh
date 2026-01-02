#!/usr/bin/env bash
#
# backup.sh - Backup Odoo database and filestore
#

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
BACKUP_DIR="./backups/$(date +%Y%m%d_%H%M%S)"
DB_NAME="${DB_NAME:-odoo_smallbiz}"
CONTAINER_NAME="odoo_db"

echo -e "${BLUE}► Starting Odoo backup...${NC}"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Backup database
echo -e "${YELLOW}► Backing up database...${NC}"
docker exec "$CONTAINER_NAME" pg_dump -U odoo -Fc "$DB_NAME" > "$BACKUP_DIR/database.dump"
echo -e "${GREEN}  ✓ Database backed up${NC}"

# Backup filestore
echo -e "${YELLOW}► Backing up filestore...${NC}"
docker run --rm \
    --volumes-from odoo_smallbiz \
    -v "$BACKUP_DIR":/backup \
    alpine tar czf /backup/filestore.tar.gz /var/lib/odoo/filestore
echo -e "${GREEN}  ✓ Filestore backed up${NC}"

# Backup custom addons
echo -e "${YELLOW}► Backing up custom addons...${NC}"
tar czf "$BACKUP_DIR/custom-addons.tar.gz" addons-custom
echo -e "${GREEN}  ✓ Custom addons backed up${NC}"

# Backup configuration
echo -e "${YELLOW}► Backing up configuration...${NC}"
cp .env "$BACKUP_DIR/"
cp docker-compose.yml "$BACKUP_DIR/"
echo -e "${GREEN}  ✓ Configuration backed up${NC}"

echo ""
echo -e "${GREEN}✓ Backup complete!${NC}"
echo "  Location: $BACKUP_DIR"
echo ""

# Clean old backups (keep last 7 days)
echo -e "${YELLOW}► Cleaning old backups...${NC}"
find ./backups -type d -mtime +7 -exec rm -rf {} \; 2>/dev/null || true
echo -e "${GREEN}  ✓ Old backups removed${NC}"
