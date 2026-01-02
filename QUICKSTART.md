# Odoo Small Business - Quick Start Guide

Get your small business ERP up and running in under 30 minutes.

## Prerequisites

### For Development Setup
- Python 3.10 or higher
- PostgreSQL 14 or higher
- 4GB RAM minimum
- 10GB disk space

### For Docker/Production Setup
- Docker Engine 20.10+
- Docker Compose 2.0+
- 4GB RAM minimum
- 20GB disk space

---

## Quick Start (Docker - Recommended)

The fastest way to get started is using Docker:

### 1. Choose Your Business Profile

We've pre-configured Odoo for different business types:

| Profile | Best For | Key Modules |
|---------|----------|-------------|
| **minimal** | Solopreneurs, very small teams | Core ERP, contacts, accounting |
| **service** | Consultants, agencies, freelancers | CRM, project management, timesheets |
| **product** | Retailers, distributors, e-commerce | Inventory, sales, delivery |
| **retail** | Shops, cafes, restaurants | Point of sale, inventory |

### 2. Run Setup

```bash
# For minimal setup (fastest)
./setup-prod.sh minimal

# For service businesses
./setup-prod.sh service

# For product-based businesses
./setup-prod.sh product

# For retail/POS
./setup-prod.sh retail
```

### 3. Access Your ERP

The setup will:
- Install and configure Odoo automatically
- Generate secure passwords (saved in `.env` file)
- Start all required services
- Initialize your chosen modules

**Access:** http://localhost:8069

**Default Login:**
- Email: `admin`
- Password: (shown at end of setup, saved in `.env`)

---

## Development Setup

For customizing Odoo or developing modules:

### 1. Initial Setup

```bash
# Install with profile
./setup-dev.sh minimal
```

This will:
- Create Python virtual environment
- Install all dependencies
- Create database
- Initialize Odoo with selected modules

### 2. Start Development Server

```bash
# Activate virtual environment
source venv/bin/activate

# Start server
./run-dev.sh
```

### 3. Development Features

The development server includes:
- **Auto-reload**: Restarts on code changes
- **QWeb reload**: Refreshes templates automatically
- **Debug mode**: Detailed error messages
- **Verbose logging**: See everything in console

---

## First Steps After Setup

### 1. Configure Your Company

1. Go to **Settings** → **General Settings**
2. Click **Edit** on your company
3. Update:
   - Company name and logo
   - Address and contact information
   - Tax ID and business number
   - Fiscal year (start date)

### 2. Set Up Users

1. Go to **Settings** → **Users & Companies**
2. Click **Create** to add users
3. Assign appropriate access rights:
   - **Internal User**: For employees
   - **Portal User**: For customers/suppliers

### 3. Configure Chart of Accounts

**Critical for accounting:**

1. Go to **Accounting** → **Configuration** → **Settings**
2. Enable your country's localization
3. Install the chart of accounts for your country
4. Set up your fiscal year

### 4. Import Your Data

You can import:
- **Contacts**: Customers and suppliers
- **Products**: Your product catalog
- **Bank accounts**: For payments

Go to any list view, click **Import**, and upload CSV files.

---

## Module Profiles Explained

### Minimal Profile (8 modules)
**Best for:** Solopreneurs, freelancers

**Includes:**
- Base framework and messaging
- Contact management
- Product catalog
- Sales teams
- Core accounting
- Customer portal

**Setup time:** ~5 minutes

**Use cases:**
- Invoicing clients
- Tracking customers
- Basic financial reports

### Service Profile (13 modules)
**Best for:** Consultants, agencies, service providers

**Everything in Minimal, plus:**
- CRM (lead and opportunity tracking)
- Project management
- Time tracking
- Analytic accounting
- Sales orders and quotations

**Setup time:** ~10 minutes

**Use cases:**
- Managing client projects
- Tracking billable hours
- Sales pipeline
- Project profitability

### Product Profile (13 modules)
**Best for:** Retail, distribution, e-commerce

**Everything in Minimal, plus:**
- CRM
- Inventory management
- Sales and inventory integration
- Delivery management
- Purchase orders

**Setup time:** ~10 minutes

**Use cases:**
- Managing stock levels
- Order fulfillment
- Shipping management
- Supplier management

### Retail Profile (12 modules)
**Best for:** Physical stores, cafes, restaurants

**Everything in Minimal, plus:**
- Inventory management
- Point of Sale
- Barcode scanning

**Setup time:** ~10 minutes

**Use cases:**
- Retail counter sales
- Cash management
- Inventory tracking
- Barcode-based checkout

---

## Common Tasks

### Install Additional Modules

```bash
# Development
./odoo-bin -d odoo_smallbiz -i module_name

# Docker
docker-compose exec odoo odoo -d odoo_smallbiz -i module_name
```

### Backup Your Data

```bash
# Automated backup
./backup.sh
```

### View Logs

```bash
# Docker
docker-compose logs -f

# Development
tail -f logs/odoo.log
```

### Stop Services

```bash
# Docker
docker-compose down

# Development
# Press Ctrl+C in terminal
```

### Update Odoo

```bash
# Docker
docker-compose pull
docker-compose up -d

# Development
git pull
source venv/bin/activate
pip install -r requirements.txt
```

---

## Configuration Files

### `.env` - Environment Variables (Production)
```bash
DB_PASSWORD=your_secure_password
ADMIN_PASSWORD=your_admin_password
DB_NAME=odoo_smallbiz
MODULES=base_setup,mail,contacts,portal,product,sales_team,account
```

### `etc/odoo.conf` - Odoo Configuration
Main configuration file for database connections, performance settings, etc.

### `docker-compose.yml` - Docker Services
Defines Docker containers for Odoo and PostgreSQL.

---

## Troubleshooting

### Port Already in Use
```bash
# Check what's using port 8069
lsof -i :8069

# Change port in .env or docker-compose.yml
PORT=8070 ./setup-prod.sh minimal
```

### Database Connection Error
```bash
# Ensure PostgreSQL is running
docker-compose ps

# Restart services
docker-compose restart
```

### Out of Memory
Edit `docker-compose.yml` and reduce workers:
```yaml
command: >
  odoo
  --workers=2  # Reduce from 4
```

### Module Installation Failed
```bash
# Update module list
docker-compose exec odoo odoo -d odoo_smallbiz -u all --stop-after-init

# Reinstall specific module
docker-compose exec odoo odoo -d odoo_smallbiz -i module_name --stop-after-init
```

---

## Performance Tips

### For Small Businesses (1-10 users)
- Workers: 2-4
- Memory: 4GB
- Database connections: 64

### For Growing Businesses (10-50 users)
- Workers: 4-8
- Memory: 8GB
- Database connections: 128

### Optimization Settings
In `etc/odoo.conf`:
```ini
# Enable caching
limit_memory_hard = 2684354560
limit_request = 8192

# Database pool
db_maxconn = 64

# Logging (reduce for performance)
log_level = warn
```

---

## Security Best Practices

### 1. Change Default Passwords
```bash
# Regenerate passwords
rm .env
./setup-prod.sh minimal
```

### 2. Enable HTTPS (Production)
Use a reverse proxy (nginx) with SSL certificates:
```bash
# Install certbot
sudo apt install certbot python3-certbot-nginx

# Generate certificate
sudo certbot --nginx -d your-domain.com
```

### 3. Regular Backups
```bash
# Add to crontab
crontab -e

# Daily backup at 2 AM
0 2 * * * /path/to/odoo/backup.sh
```

### 4. Restrict Database Access
In `etc/odoo.conf`:
```ini
list_db = False  # Hide database manager
dbfilter = ^odoo_.*  # Only show odoo_ databases
```

### 5. Firewall Rules
```bash
# Allow only necessary ports
sudo ufw allow 22/tcp   # SSH
sudo ufw allow 80/tcp   # HTTP
sudo ufw allow 443/tcp  # HTTPS
sudo ufw enable
```

---

## Getting Help

### Documentation
- Odoo Official: https://www.odoo.com/documentation/master/
- Project Plan: See `PROJECT_PLAN.md`
- Module Reference: https://www.odoo.com/apps/modules

### Community
- Forum: https://www.odoo.com/forum
- Stack Overflow: https://stackoverflow.com/questions/tagged/odoo
- Discord: https://discord.gg/odoo

### Support
For this small business setup:
- Check logs: `docker-compose logs`
- Review configuration: `etc/odoo.conf`
- Check database: `docker exec -it odoo_db psql -U odoo`

---

## Next Steps

1. ✓ **Set up your profile** - Choose business type and run setup
2. ✓ **Configure company** - Add your business details
3. ✓ **Set up users** - Add team members
4. ✓ **Import data** - Migrate existing contacts/products
5. ✓ **Customize** - Add fields, workflows, reports as needed
6. ✓ **Train team** - Get everyone using the system
7. ✓ **Iterate** - Add more modules as you grow

---

## Cost Comparison

### Our Setup
- **Software:** Free (community edition)
- **Hosting:** $20-50/month (VPS)
- **Total:** ~$300-600/year

### Odoo Enterprise
- **License:** ~$30-60/user/month
- **Hosting:** Included or separate
- **Total:** ~$3,600-7,200/year (for 10 users)

**Savings:** ~90% for small businesses!

---

**You're ready to go!** Run `./setup-prod.sh minimal` to get started now.
