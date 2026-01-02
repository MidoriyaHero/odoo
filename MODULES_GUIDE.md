# Odoo Small Business - Module Selection Guide

This guide helps you understand which Odoo modules are essential for small business and which to avoid.

---

## The Philosophy: Less is More

**Odoo has 600+ modules. You need 10-15.**

Installing too many modules leads to:
- ❌ Overwhelming interface
- ❌ Confusing workflows
- ❌ Performance degradation
- ❌ Higher learning curve
- ❌ More maintenance

**Our approach:** Start minimal, add only what you need.

---

## Core Foundation (Always Required)

These 8 modules form the foundation of any Odoo installation:

### base_setup
**Purpose:** Initial system configuration  
**Complexity:** ⭐ Very Low  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Can be disabled?** ❌ No

### mail
**Purpose:** Messaging, notifications, email integration  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Features:**
- Internal messaging between users
- Email gateway for sending/receiving emails
- Document attachments
- @mentions and notifications
- Message history on all records

### contacts
**Purpose:** Address book and contact management  
**Complexity:** ⭐ Very Low  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Features:**
- Customer and supplier database
- Contact persons and addresses
- Job titles and departments
- Communication history

### product
**Purpose:** Product and service catalog  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Features:**
- Product definitions
- Pricing and costing
- Product categories and variants
- Product images and descriptions

### sales_team
**Purpose:** Sales team organization  
**Complexity:** ⭐ Very Low  
**Business Value:** ⭐⭐⭐⭐ High  
**Features:**
- Sales team definitions
- Sales channels
- Dashboard per team
- Sales performance metrics

### account
**Purpose:** Core accounting and invoicing  
**Complexity:** ⭐⭐⭐ High  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Features:**
- Chart of accounts
- Invoicing (customer and vendor)
- Payment tracking
- Basic financial reports
- Tax management

### portal
**Purpose:** Customer/supplier portal  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐⭐⭐ High  
**Features:**
- Customer self-service portal
- Order tracking
- Document sharing
- Support tickets

### web
**Purpose:** Web interface framework  
**Complexity:** N/A  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Can be disabled?** ❌ No

---

## Business Function Modules

Choose based on your business type:

### Customer Relationship Management

#### crm
**Purpose:** Lead and opportunity tracking  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐ High (for B2B)  
**Best for:** Service businesses, B2B sales  
**Not needed for:** Simple retail, cash-only businesses  

**Features:**
- Lead capture and qualification
- Opportunity pipeline (kanban)
- Sales forecasting
- Customer communication log
- Lost reason analysis

**When to install:**
- ✅ You have a sales process longer than 1 day
- ✅ You track leads before they become customers
- ✅ Multiple salespeople need coordination
- ❌ Every sale is immediate/transactional

### Sales Management

#### sale
**Purpose:** Quotations and sales orders  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐⭐ Critical  
**Best for:** All businesses except simple POS  

**Features:**
- Professional quotations
- Sales order management
- Order confirmation emails
- Upselling/cross-selling
- Multiple pricelists

**When to install:**
- ✅ You create quotes/estimates
- ✅ You deliver products/services over time
- ✅ You need order tracking
- ❌ Every sale is immediate cash transaction

### Project Management

#### project
**Purpose:** Task and project management  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐ High (for services)  
**Best for:** Service businesses, consulting, agencies  

**Features:**
- Project creation and tracking
- Task assignments with deadlines
- Project stages (kanban)
- Project planning (Gantt)
- Time tracking integration

**When to install:**
- ✅ You deliver services over time
- ✅ Multiple people work on deliverables
- ✅ You need to track project status
- ❌ Every sale is a simple product transaction

#### project_timesheet
**Purpose:** Time tracking for billing  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐⭐⭐ High (for hourly billing)  
**Best for:** Consultants, agencies, lawyers  

**Features:**
- Daily timesheets
- Time tracking per task
- Timesheet approval workflow
- Invoice from timesheets

**When to install:**
- ✅ You bill by the hour
- ✅ You need to track where time goes
- ✅ You report time to clients
- ❌ Fixed-price projects only

#### analytic
**Purpose:** Project-based accounting  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐ High (for services)  
**Best for:** Project-based businesses  

**Features:**
- Analytic accounts (cost centers)
- Project profitability analysis
- Cost allocation
- Budget tracking

**When to install:**
- ✅ You track project profitability
- ✅ You need cost allocation
- ✅ You have multiple revenue streams

### Inventory Management

#### stock
**Purpose:** Inventory and warehouse management  
**Complexity:** ⭐⭐⭐ High  
**Business Value:** ⭐⭐⭐⭐⭐ Critical (for products)  
**Best for:** Product-based businesses  

**Features:**
- Multi-location inventory
- Stock moves and transfers
- Inventory adjustments
- Inventory valuation
- Reordering rules

**When to install:**
- ✅ You hold physical inventory
- ✅ You need to track stock levels
- ✅ You have multiple storage locations
- ❌ Drop shipping only (no inventory)

#### sale_stock
**Purpose:** Sales-inventory integration  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐⭐ Critical (for products)  
**Dependencies:** sale, stock  

**Features:**
- Stock availability on sales orders
- Automatic stock reservation
- Delivery orders from sales
- Backorder management

**When to install:**
- ✅ You sell physical products
- ✅ You need stock visibility
- ❌ Services only

#### delivery
**Purpose:** Shipping management  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐ High (for e-commerce)  
**Best for:** E-commerce, product businesses  

**Features:**
- Delivery carriers integration
- Shipping labels
- Tracking numbers
- Delivery costs

**When to install:**
- ✅ You ship products to customers
- ✅ You need tracking integration
- ❌ Local pickup only

#### purchase
**Purpose:** Purchase order management  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐ High (for products)  
**Best for:** Product-based businesses  

**Features:**
- Supplier purchase orders
- Request for quotations
- Receive products
- Supplier pricelists

**When to install:**
- ✅ You restock inventory
- ✅ You buy from suppliers
- ❌ You make products (see Manufacturing)

### Point of Sale

#### point_of_sale
**Purpose:** Retail counter sales  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐⭐⭐ Critical (for retail)  
**Best for:** Physical retail stores  

**Features:**
- Touch-friendly POS interface
- Receipt printing
- Cash management
- Multiple payment methods
- POS session reports

**When to install:**
- ✅ You have a physical store
- ✅ You sell face-to-face
- ❌ Online sales only

#### barcodes
**Purpose:** Barcode scanning  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐⭐⭐ High (for retail)  
**Dependencies:** None  

**Features:**
- Barcode scanning
- Barcode nomenclatures
- Product labeling

**When to install:**
- ✅ Products have barcodes
- ✅ You use scanners
- ❌ Manual entry only

### Website & E-commerce

#### website
**Purpose:** Website builder  
**Complexity:** ⭐⭐ Medium  
**Business Value:** ⭐⭐⭐ Medium  
**Best for:** Businesses needing web presence  

**Features:**
- Drag-and-drop website builder
- Blog
- SEO tools
- Contact forms
- Multi-language

**When to install:**
- ✅ You need a simple website
- ✅ You want content management
- ❌ You have a separate website (WordPress, etc.)

#### website_sale
**Purpose:** E-commerce storefront  
**Complexity:** ⭐⭐⭐ High  
**Business Value:** ⭐⭐⭐⭐ High (for online sales)  
**Dependencies:** website, sale, stock  

**Features:**
- Online product catalog
- Shopping cart
- Payment gateways
- Shipping methods
- Customer accounts

**When to install:**
- ✅ You sell online
- ✅ You need full e-commerce
- ❌ You use Shopify/WooCommerce instead

### Human Resources

#### hr
**Purpose:** Employee management  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐⭐ Medium  
**Best for:** Businesses with 5+ employees  

**Features:**
- Employee database
- Organizational structure
- Employee contracts
- Departure tracking

**When to install:**
- ✅ You have 5+ employees
- ✅ You need HR records
- ❌ Solo or 2-3 people

#### hr_attendance
**Purpose:** Attendance tracking  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐ Low-Medium  
**Dependencies:** hr  

**When to install:**
- ✅ You track employee hours
- ✅ You need attendance records
- ❌ Flexible schedules

#### hr_holidays
**Purpose:** Leave management  
**Complexity:** ⭐ Low  
**Business Value:** ⭐⭐⭐ Medium  
**Dependencies:** hr  

**When to install:**
- ✅ You track paid time off
- ✅ You need approval workflows
- ❌ No employees or very flexible

---

## Modules to Avoid (Initially)

### Too Complex for Small Businesses

#### Manufacturing (MRP) Modules
- mrp, mrp_subcontracting, quality, etc.
- **Why avoid:** Complex production planning, overkill for simple operations
- **When to consider:** You have a factory with complex production lines

#### Advanced Accounting
- account_asset, account_budget, account_analytic_default
- **Why avoid:** Extra complexity, rarely needed initially
- **When to consider:** You have complex accounting needs or regulatory requirements

#### Marketing Automation
- marketing_automation, sms_marketing, social
- **Why avoid:** Expensive integrations, learning curve
- **When to consider:** You have marketing team and budget

#### Enterprise Features
- account_invoice_payment upfront_payment
- **Why avoid:** Requires enterprise edition
- **When to consider:** You're willing to pay for Odoo Enterprise

#### Advanced Integrations
- payment_*, *edi*, *peppol*
- **Why avoid:** Specific payment gateways, EDI integration
- **When to consider:** You specifically need these integrations

---

## Module Dependencies

Understanding dependencies helps prevent issues:

### Dependency Chain
```
base_setup
    ↓
mail
    ↓
contacts, product, sales_team, account
    ↓
portal, web
    ↓
[Business modules]
```

### Common Dependency Groups

**Sales & CRM:**
```
sales_team → crm → sale → sale_payment
```

**Projects & Services:**
```
analytic → project → project_timesheet → sale_timesheet
```

**Inventory & Products:**
```
product → stock → sale_stock → delivery
```

**Point of Sale:**
```
product → stock → point_of_sale → barcodes
```

**Accounting:**
```
account → account_payment → account_invoice
```

---

## Installation Order Matters

Always install in this order:

1. **Foundation** (base_setup, mail, web)
2. **Core data** (contacts, product)
3. **Business frameworks** (sales_team, account, analytic)
4. **Business functions** (crm, sale, project, stock)
5. **Integrations** (sale_stock, delivery, website_sale)

**Why?** Dependent modules require base modules to be initialized first.

---

## Module Maintenance

### Keep Updated
```bash
# Update all installed modules
./odoo-bin -d database -u all --stop-after-init
```

### Safe Removal
```bash
# Uninstall modules (reverses dependencies)
./odoo-bin -d database --uninstall module_name
```

### Add Later
```bash
# Install new module
./odoo-bin -d database -i module_name
```

---

## Decision Tree

```
Need CRM?
├─ Yes: Install crm
└─ No: Skip

Sell physical products?
├─ Yes: Install stock + sale_stock
└─ No: Skip

Sell services/projects?
├─ Yes: Install project + project_timesheet + analytic
└─ No: Skip

Ship products to customers?
├─ Yes: Install delivery
└─ No: Skip

Have physical store?
├─ Yes: Install point_of_sale + barcodes
└─ No: Skip

Sell online?
├─ Yes: Install website + website_sale
└─ No: Skip

Have 5+ employees?
├─ Yes: Install hr + (hr_attendance if needed)
└─ No: Skip
```

---

## Recommendations by Business Type

### Consultant/Freelancer
**Modules:** 8 (minimal) + crm + project + project_timesheet + analytic + sale  
**Total:** 13 modules

### Digital Agency
**Modules:** 8 (minimal) + crm + project + project_timesheet + analytic + sale  
**Total:** 13 modules

### Retail Store
**Modules:** 8 (minimal) + stock + point_of_sale + barcodes + sale_stock  
**Total:** 12 modules

### Restaurant/Cafe
**Modules:** 8 (minimal) + stock + point_of_sale + barcodes  
**Total:** 11 modules

### E-commerce Store
**Modules:** 8 (minimal) + stock + sale_stock + delivery + website + website_sale  
**Total:** 13 modules

### Wholesale/Distributor
**Modules:** 8 (minimal) + crm + stock + sale_stock + delivery + purchase  
**Total:** 13 modules

### Manufacturing (Simple)
**Modules:** 8 (minimal) + stock + sale_stock + purchase + mrp  
**Total:** 13 modules

---

## Final Advice

### Start Small
1. Install minimal profile (8 modules)
2. Learn the system
3. Add modules as you identify needs
4. Never install a module "just in case"

### Remove Unused
If a module has been unused for 3 months, uninstall it:
- Reduces complexity
- Improves performance
- Simplifies UI

### Document Why
Keep a simple log:
```
2025-01-02: Installed crm - Need to track sales pipeline
2025-01-15: Installed project - Client projects require tracking
2025-02-01: Removed hr_attendance - Not using, everyone has flexible schedule
```

---

**Remember:** A simpler system that people actually use is better than a complex system that people ignore.
