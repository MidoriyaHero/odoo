# Odoo Small Business ERP

A streamlined, pre-configured Odoo setup for small businesses (1-50 employees). Focuses on essential modules that provide maximum value with minimal complexity.

## 🚀 Quick Start

Get up and running in under 30 minutes:

```bash
# Choose your business profile and run
./setup-prod.sh minimal    # Solopreneurs
./setup-prod.sh service    # Service businesses (consulting, agencies)
./setup-prod.sh product    # Product businesses (retail, e-commerce)
./setup-prod.sh retail     # Physical stores, restaurants
```

Access at: **http://localhost:8069**

**Default login:** `admin` (password shown after setup)

---

## 📚 Documentation

- **[QUICKSTART.md](QUICKSTART.md)** - Get started in 30 minutes
- **[PROJECT_PLAN.md](PROJECT_PLAN.md)** - Complete project plan and strategy
- **[MODULES_GUIDE.md](MODULES_GUIDE.md)** - Which modules to use and why

---

## 🎯 Why This Project?

### The Problem
Odoo has **600+ modules**, making it overwhelming for small businesses:
- ❌ Too complex to choose the right combination
- ❌ Steep learning curve for non-technical users
- ❌ Enterprise features get in the way
- ❌ Expensive enterprise pricing ($30-60/user/month)

### Our Solution
- ✅ **Pre-configured profiles** for different business types
- ✅ **10-15 essential modules** (not 100+)
- ✅ **One-command setup** with automated scripts
- ✅ **Free** (community edition) + your hosting only
- ✅ **Focused on small business** needs

---

## 📦 Business Profiles

### Minimal (8 modules)
**For:** Solopreneurs, freelancers, very small teams

**Includes:**
- Core framework and messaging
- Contact management
- Product catalog
- Sales teams
- Basic accounting
- Customer portal

**Setup:** ~5 minutes

### Service (13 modules)
**For:** Consultants, agencies, service providers

**Everything in Minimal, plus:**
- CRM (lead tracking)
- Project management
- Time tracking
- Sales orders

**Setup:** ~10 minutes

### Product (13 modules)
**For:** Retailers, distributors, e-commerce

**Everything in Minimal, plus:**
- CRM
- Inventory management
- Sales & inventory integration
- Delivery management
- Purchase orders

**Setup:** ~10 minutes

### Retail (12 modules)
**For:** Physical stores, cafes, restaurants

**Everything in Minimal, plus:**
- Inventory management
- Point of Sale
- Barcode scanning

**Setup:** ~10 minutes

---

## 🛠️ Setup Options

### Option 1: Docker (Recommended)
Fastest, easiest, most reliable:

```bash
./setup-prod.sh minimal
```

**Prerequisites:**
- Docker
- Docker Compose

**Time:** 10-15 minutes

### Option 2: Development
For customizing Odoo:

```bash
./setup-dev.sh minimal
source venv/bin/activate
./run-dev.sh
```

**Prerequisites:**
- Python 3.10+
- PostgreSQL 14+

**Time:** 15-30 minutes

---

## 📋 Features

### Core Features (All Profiles)
- 📝 Contact management (customers, suppliers)
- 📦 Product/service catalog
- 💰 Invoicing and payments
- 👥 Team management
- 📊 Reporting and dashboards
- 🔔 Notifications and messaging
- 🌐 Customer portal

### Service Business Features
- 🎯 Lead and opportunity tracking
- 📅 Project management
- ⏱️ Timesheet tracking
- 💵 Project invoicing
- 📈 Profitability analysis

### Product Business Features
- 📊 Inventory management
- 🚚 Delivery and shipping
- 📦 Stock level tracking
- 🔁 Reorder management
- 🛒 Purchase orders

### Retail Features
- 🏪 Point of Sale
- 📱 Barcode scanning
- 💳 Multiple payment methods
- 🧾 Receipt printing
- 💵 Cash management

---

## 💰 Cost Comparison

### Our Solution
- **Software:** Free (Odoo Community)
- **Hosting:** $20-50/month (VPS)
- **Total:** ~$300-600/year

### Odoo Enterprise
- **License:** ~$30-60/user/month
- **Hosting:** Included or separate
- **Total:** ~$3,600-7,200/year (10 users)

**Savings:** ~90% for small businesses!

---

## 🎓 Learning Resources

### For Beginners
1. Read [QUICKSTART.md](QUICKSTART.md)
2. Choose your profile and run setup
3. Complete first-time configuration
4. Import your data
5. Train your team

### For Understanding Modules
- Read [MODULES_GUIDE.md](MODULES_GUIDE.md)
- Learn which modules you need
- Understand dependencies
- Avoid over-installing

### For Planning
- Read [PROJECT_PLAN.md](PROJECT_PLAN.md)
- Understand implementation phases
- Learn maintenance procedures
- Plan growth strategy

---

## 🔧 Common Tasks

### Start Services
```bash
docker-compose up -d
```

### View Logs
```bash
docker-compose logs -f
```

### Backup Data
```bash
./backup.sh
```

### Stop Services
```bash
docker-compose down
```

### Install Module
```bash
docker-compose exec odoo odoo -d odoo_smallbiz -i module_name
```

---

## 📊 Module Selection

### The Golden Rule
**Start minimal, add only what you need.**

### Core Modules (8) - Always Required
```
base_setup, mail, contacts, product, sales_team, account, portal, web
```

### Add Based on Needs
- **CRM?** → Add `crm`
- **Projects?** → Add `project`, `project_timesheet`
- **Inventory?** → Add `stock`, `sale_stock`
- **POS?** → Add `point_of_sale`, `barcodes`
- **E-commerce?** → Add `website`, `website_sale`

**Avoid:** Manufacturing, advanced accounting, marketing automation (unless needed)

See [MODULES_GUIDE.md](MODULES_GUIDE.md) for complete guidance.

---

## 🔒 Security

### Production Best Practices
1. ✅ Change default passwords
2. ✅ Enable HTTPS (SSL certificates)
3. ✅ Regular backups
4. ✅ Restrict database access
5. ✅ Configure firewall rules
6. ✅ Keep dependencies updated

### Backup Strategy
```bash
# Automated daily backups
crontab -e
0 2 * * * /path/to/odoo/backup.sh
```

---

## 🚀 Performance

### Small Business (1-10 users)
- Workers: 2-4
- Memory: 4GB
- Database connections: 64

### Growing Business (10-50 users)
- Workers: 4-8
- Memory: 8GB
- Database connections: 128

### Optimization Tips
- Enable caching
- Use database indexes
- Archive old data
- Limit log verbosity

---

## 🆘 Troubleshooting

### Common Issues

**Port already in use:**
```bash
lsof -i :8069  # Check what's using port
PORT=8070 ./setup-prod.sh minimal
```

**Database connection error:**
```bash
docker-compose restart
```

**Out of memory:**
```yaml
# Edit docker-compose.yml
--workers=2  # Reduce workers
```

For more troubleshooting, see [QUICKSTART.md](QUICKSTART.md).

---

## 📈 Implementation Roadmap

### Week 1: Foundation
- Core setup and configuration
- Company information
- User accounts
- Basic data import

### Week 2: Core Operations
- Product catalog
- Customer/supplier database
- Invoicing workflow
- CRM (if needed)

### Week 3-4: Specialization
- Projects (service businesses)
- Inventory (product businesses)
- POS (retail businesses)

### Week 5-6: Optimization
- Custom reports
- Automation
- Training
- Performance tuning

---

## 🤝 Support

### Documentation
- Odoo Official: https://www.odoo.com/documentation/master/
- Community Forum: https://www.odoo.com/forum
- Stack Overflow: https://stackoverflow.com/questions/tagged/odoo

### Project Support
- Check logs: `docker-compose logs`
- Review configuration: `etc/odoo.conf`
- See [QUICKSTART.md](QUICKSTART.md) for detailed help

---

## 📝 File Structure

```
odoo/
├── PROJECT_PLAN.md          # Complete project strategy
├── QUICKSTART.md            # Getting started guide
├── MODULES_GUIDE.md         # Module selection guide
├── README_SMALL_BUSINESS.md # This file
│
├── setup-dev.sh             # Development setup
├── run-dev.sh               # Development server
├── setup-prod.sh            # Production setup (Docker)
├── backup.sh                # Backup script
│
├── docker-compose.yml       # Docker configuration
├── etc/
│   └── odoo.conf           # Odoo configuration
│
├── addons/                  # Core Odoo modules (600+)
├── addons-custom/           # Your custom modules
└── data/                    # Runtime data
```

---

## 🎯 Success Metrics

### Setup Success
- ✅ System runs in <30 minutes
- ✅ Module count: 10-15 (not 100+)
- ✅ First invoice created same day
- ✅ Training time: <2 hours

### Business Success
- ✅ 80%+ team adoption within 1 month
- ✅ Reduced manual data entry
- ✅ Improved cash flow visibility
- ✅ Better customer relationships

---

## 🚦 Next Steps

1. ✅ **Choose your profile** - Match business type
2. ✅ **Run setup script** - One-command deployment
3. ✅ **Configure system** - Add company details
4. ✅ **Import data** - Migrate contacts/products
5. ✅ **Train team** - Get everyone onboard
6. ✅ **Iterate** - Add features as you grow

---

## 💡 Philosophy

**Simplicity through curation, not complexity through features.**

We believe small businesses need:
- Essential tools, not everything
- Quick setup, not weeks of configuration
- Focus on work, not learning software
- Growth at their pace, not forced complexity

**Start simple, grow smart.**

---

## 📜 License

This project uses Odoo Community Edition (LGPL-3).

Odoo is a trademark of Odoo SA.

---

## 🙏 Acknowledgments

Built on top of [Odoo](https://www.odoo.com) - The world's best open-source ERP.

Curated and configured for small business success.

---

**Ready to transform your business?**

```bash
./setup-prod.sh minimal
```

Access at http://localhost:8069

**Questions?** Start with [QUICKSTART.md](QUICKSTART.md)
