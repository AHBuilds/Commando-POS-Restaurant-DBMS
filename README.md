# Commando-POS-Restaurant-DBMS
**Commando POS** is a normalized MySQL relational database designed to power end-to-end restaurant operations, covering front-of-house point-of-sale (POS) order routing, split-tender billing, recipe-level food costing, vendor supply management, and employee timekeeping.

![Commando POS Entity Relationship Diagram](Diagram(s)/CommandoPOS-ERD.png)

---

## Repository Structure

```text
commando-Pos-Restaurant-DBMS/
├── Database/
│   ├── commandopos_schema_dump.sql      # Full schema DDL, reporting views, and baseline data
│   └── commandopos_demo_data.sql        # Extended demo dataset for testing all reporting views
├── Diagram(s)/
│   ├── AHCommandoPOS-Final ERD.mwb     # Reverse-engineered MySQL Workbench ERD model
│   └── CommandoPOS-ERD.png                   # High-resolution visual export of the schema
├── Queries/
│   └── ComandoPOS-Queries.sql       # 20 analytical SQL views + 1 stored procedure
├── LICENSE                       # MIT License
└── README.md                     # Project documentation
```

---

## Database Architecture (19 Tables)

The schema is organized into five integrated operational domains:

1. **Front-of-House & Order Routing (`orders`, `order_items`, `order_extras`, `tables`, `customers`)**
   * Tracks dine-in and takeout tickets (`delivery_type`), table availability states, server assignments, and kitchen status.
   * Supports itemized order modifiers (`order_extras`) and customer tab balances (`running_total`).
2. **Menu & Multi-Tier Pricing (`menu_items`, `taxes`, `discounts`)**
   * Organizes items by category (`Starters`, `Mains`, `Drinks`), flags alcoholic beverages, and links to specific tax brackets (`General Sales Tax`, `Alcohol Tax`, `No Tax`).
   * Includes built-in promotional pricing tiers (`price`, `price_halfoff`, `price_free`).
3. **Billing, Split Checks & Refunds (`payments`, `ticket_splits`, `refunds`)**
   * Records `Cash` and `Card` payments, gratuities, discounts, multi-tender split checks, and itemized refund logs.
4. **Inventory, Recipes & Vendor Supply (`vendors`, `vendor_orders`, `provisions`, `provision_log`, `ingredients`, `recipes`, `menu_item_ingredients`)**
   * Connects bulk vendor shipments (`provisions`) to recipe-level ingredients and unit costs to track food-cost margins and remaining serving capacity.
5. **Workforce, Timekeeping & Payroll (`employees`, `roles`, `timekeeping`, `payroll_summary`)**
   * Tracks staff roles, shift clock-in/clock-out timestamps, weekly hours worked, and pay-period earnings.

---

## Business Intelligence & Routines (`Queries/ComandoPOS-Queries.sql`)

To support daily operations without complex application-side queries, the database includes **20 pre-built SQL views** and **1 stored procedure**:

* **Front-of-House & Kitchen:** `activeticketsbyserverview`, `closedticketstodaybyserverview`, `ticketsbydeliverytypeview`, `kitchenordersbytableview`, `orderitemsbyservicetypeview`
* **Sales & Financial Auditing:** `totalsalesbydayview`, `totalsalesbytenderperdayview`, `taxcalculationsview`, `gratuitycalculationsview`, `hourlyorderstatsview`, `fullorderdetailsview`
* **Menu & Costing:** `fetchmenubycategoryview`, `threepricespermenuitemview`, `menuitemoptionsview`, `menuitemingredientsview`, `menuitemswithprofitmarginview`, plus the `UpdateMenuItemCost` stored procedure
* **Inventory & Purchasing:** `provisioningallotmentsview`, `vendormonthlyspendingview`
* **HR & Payroll:** `employeesbyroleview`, `weeklyemployeehoursview`

---

## Quick Setup & Installation

1. Open **MySQL Workbench** and connect to your local MySQL 8.0+ server.
2. Go to **Server > Data Import** and select **Import from Self-Contained File**.
3. Browse to `Database/commandopos_schema_dump.sql`.
4. Next to **Default Target Schema**, click **New...**, enter `commandopos`, and click **OK**.
5. Click **Start Import**, then right-click the **Schemas** sidebar and select **Refresh All**.
6. *(Optional)* Run `Database/commandopos_demo_data.sql` and `Queries/ComandoPOS-Queries.sql` in a query tab to populate extended demo records and load the `UpdateMenuItemCost` stored procedure.

---

## Planned Schema Enhancements (v2 Roadmap)

* **Consolidate Recipe Junctions:** Merge `recipes` and `menu_item_ingredients` into a single normalized junction table to eliminate duplicate ingredient-cost tracking.
* **Dynamic Promotion Engine:** Replace static `price_halfoff` and `price_free` columns on `menu_items` with a flexible `menu_item_promotions` table supporting percentage-based and date-bounded campaigns.
* **Standardize Foreign Key Actions:** Add explicit `ON DELETE` rules across inventory and procurement tables (`ingredients`, `provisions`, `vendor_orders`) to match the core order schema.
