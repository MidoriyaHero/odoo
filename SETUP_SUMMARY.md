# 🎯 Setup at a Glance

## One-Command Quick Reference

### Choose Your Business Type

```bash
# Solo/Small Team (8 modules)
./setup-prod.sh minimal

# Consultants/Agencies (13 modules)
./setup-prod.sh service

# Retail/E-commerce (13 modules)
./setup-prod.sh product

# Physical Stores (12 modules)
./setup-prod.sh retail
```

**Access:** http://localhost:8069  
**Login:** admin (password shown after setup)

---

## 📦 Module Comparison

| Profile | Modules | Use Case | Setup Time |
|---------|---------|----------|------------|
| **minimal** | 8 | Solopreneurs | 5 min |
| **service** | 13 | Service businesses | 10 min |
| **product** | 13 | Product sellers | 10 min |
| **retail** | 12 | Physical stores | 10 min |

---

## 🚀 What Gets Installed

### All Profiles Include (8 modules):
- ✅ Base framework
- ✅ Messaging & notifications
- ✅ Contact management
- ✅ Product catalog
- ✅ Sales teams
- ✅ Accounting & invoicing
- ✅ Customer portal
- ✅ Web interface

### Service Businesses Add:
- 🎯 CRM (lead tracking)
- 📁 Project management
- ⏱️ Timesheets
- 💵 Sales orders
- 📊 Project profitability

### Product Businesses Add:
- 🎯 CRM
- 📦 Inventory management
- 🚚 Delivery management
- 🔄 Purchase orders
- 🔗 Sales-inventory integration

### Retail Businesses Add:
- 📦 Inventory management
- 🏪 Point of Sale
- 📱 Barcode scanning

---

## 💰 Cost Comparison

| Solution | Annual Cost (10 users) |
|----------|----------------------|
| **Our Setup** | ~$300-600 (hosting only) |
| Odoo Enterprise | ~$3,600-7,200 |
| **Your Savings** | **~90%** |

---

## ⚡ Setup Prerequisites

### Docker Setup (Recommended)
```bash
✓ Docker Engine 20.10+
✓ Docker Compose 2.0+
✓ 4GB RAM
✓ 20GB disk space
```

### Development Setup
```bash
✓ Python 3.10+
✓ PostgreSQL 14+
✓ 4GB RAM
✓ 10GB disk space
```

---

## 📋 First Steps After Setup

1. **Configure Company** (5 min)
   - Settings → General Settings
   - Add name, logo, address
   - Set fiscal year

2. **Add Users** (5 min)
   - Settings → Users & Companies
   - Invite team members
   - Set access rights

3. **Setup Accounting** (10 min)
   - Accounting → Configuration → Settings
   - Install country's chart of accounts
   - Configure bank accounts

4. **Import Data** (15 min)
   - Contacts (customers, suppliers)
   - Products/services
   - Opening balances

**Total: ~35 minutes to fully operational**

---

## 🔧 Common Commands

```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Backup data
./backup.sh

# Restart services
docker-compose restart
```

---

## 📊 What You Can Do

### Core Features (All Businesses)
- ✅ Manage contacts (customers, suppliers)
- ✅ Track products/services
- ✅ Send invoices
- ✅ Record payments
- ✅ View reports (sales, profit, aged receivables)
- ✅ Collaborate with team

### Service Businesses
- ✅ Track leads and opportunities
- ✅ Manage projects and tasks
- ✅ Track time for billing
- ✅ Create project quotes and invoices

### Product Businesses
- ✅ Track inventory levels
- ✅ Manage stock across locations
- ✅ Process sales orders
- ✅ Handle shipping and delivery
- ✅ Reorder from suppliers

### Retail Businesses
- ✅ Process counter sales
- ✅ Accept multiple payment methods
- ✅ Track cash in registers
- ✅ Scan barcodes
- ✅ Generate receipts

---

## 🎓 Learn More

### Essential Reading
- 📖 [QUICKSTART.md](QUICKSTART.md) - Complete setup guide
- 📖 [MODULES_GUIDE.md](MODULES_GUIDE.md) - Module selection
- 📖 [PROJECT_PLAN.md](PROJECT_PLAN.md) - Implementation strategy

### For Help
- 💬 Odoo Forum: https://www.odoo.com/forum
- 📚 Official Docs: https://www.odoo.com/documentation/master/
- 🐛 Bug Reports: https://github.com/odoo/odoo/issues

---

## 🔒 Security Checklist

### Before Going Live
- [ ] Change admin password
- [ ] Enable HTTPS (SSL certificate)
- [ ] Configure firewall rules
- [ ] Set up automated backups
- [ ] Restrict database manager access
- [ ] Review user permissions
- [ ] Test restore procedure

---

## 📈 Success Timeline

### Week 1
✅ Setup and configure  
✅ Import core data  
✅ Train primary users  

### Week 2-3
✅ Full team adoption  
✅ Customize workflows  
✅ Set up automation  

### Week 4+
✅ Optimize processes  
✅ Add advanced features  
✅ Scale and grow  

---

## 🎯 Key Principles

1. **Start Minimal** - Use 10-15 modules, not 100+
2. **Add Gradually** - Install only what you need
3. **Train Continuously** - Learn as you go
4. **Iterate Often** - Improve based on usage
5. **Keep Simple** - Remove unused features

---

## 🚦 Decision Tree

```
Need to track leads?
├─ Yes: Add CRM
└─ No: Skip

Sell physical products?
├─ Yes: Add Inventory + Sales Integration
└─ No: Skip

Have projects?
├─ Yes: Add Project Management + Timesheets
└─ No: Skip

Physical store?
├─ Yes: Add Point of Sale
└─ No: Skip

Sell online?
├─ Yes: Add Website + E-commerce
└─ No: Skip
```

---

## ✅ Quick Troubleshooting

| Issue | Solution |
|-------|----------|
| Port 8069 in use | `PORT=8070 ./setup-prod.sh minimal` |
| Can't connect | `docker-compose restart` |
| Out of memory | Reduce workers in docker-compose.yml |
| Module won't install | Check logs: `docker-compose logs` |
| Forgot password | Check `.env` file or regenerate |

---

## 🎉 You're Ready!

```bash
./setup-prod.sh minimal
```

**Questions?** See [QUICKSTART.md](QUICKSTART.md) for detailed guidance.

**Need modules?** See [MODULES_GUIDE.md](MODULES_GUIDE.md) for what to install.

**Planning?** See [PROJECT_PLAN.md](PROJECT_PLAN.md) for implementation strategy.

---

**Transform your business in 30 minutes.**
