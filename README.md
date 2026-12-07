# 📦 Supply Chain Performance & Revenue Leakage Analytics

![Power BI](https://shields.io)
![Python](https://shields.io)
![Pandas](https://shields.io)
![NumPy](https://shields.io)
![SQL](https://shields.io)

## 📌 Project Overview
An end-to-end data analytics solution analyzing **65,000+ e-commerce & supply chain orders** generating **\$36.78M in Gross Sales**. This project uncovers the root causes behind a **54.83% late delivery rate** and **\$1.57M+ in revenue leakage**, connecting discount strategies, shipping SLA failures, and customer funnel drop-offs to net profitability.

---

## 📊 Executive KPIs at a Glance

| Metric | Value | Business Impact |
| :--- | :---: | :--- |
| **Total Orders** | `~66,000` | Multi-region e-commerce order volume |
| **Total Gross Sales** | `$36.78M` | Top-line revenue across all product departments |
| **Total Net Profit** | `$3.97M` | Bottom-line earnings after discounts & operational costs |
| **Late Delivery Rate** | `54.83%` | Over half of shipments exceeded scheduled delivery windows |
| **Revenue Leakage** | `$1.57M` | Gross sales tied to loss-making or leaked transactions |

---

## 🖼️ Power BI Dashboard Showcase

### 1. Executive Overview & Revenue Leakage
*Tracks high-level financial health, discount tier margin erosion, regional revenue leakage, and loss-making product categories.*
![Page 1 - Executive Overview](screenshots/page1_executive_overview.png)

### 2. Logistics & Delivery Delay Root-Cause Analysis
*Diagnoses actual vs. scheduled shipping variance, SLA failure rates across shipping modes, and top delayed countries.*
![Page 2 - Logistics & Delays](screenshots/page2_logistics_delays.png)

### 3. E-Commerce Funnel & Cart Conversion Analytics
*Connects buyer journey page views and add-to-cart clicks to completed orders and net profitability across customer segments.*
![Page 3 - E-Commerce Funnel](screenshots/page3_ecommerce_funnel.png)

---

## 🛠️ End-to-End Data Workflow

### Step 1: SQL Data Extraction & Consolidation
* Joined raw transactional tables (`Orders`, `Customers`, `Products`, `Shipping`, and `Clickstream_Logs`) into a unified 30-column analytical dataset.

### Step 2: Python Data Cleaning & Feature Engineering (`SupplyChain_Data_Cleaning_FE.ipynb`)
* **Sanitization & Type Enforcement:** Cleaned hidden line breaks/encoding characters, standardized `Order_Date` and `Shipping_Date` timestamps, and handled missing values using `Pandas`.
* **Vectorized Feature Engineering (`NumPy`):**
  * `Profit_Margin_Pct`: Calculated safe order-level profit margin percentages using `np.where`.
  * `Profitability_Status`: Classified orders into `Profitable`, `Loss-Making (Negative Margin)`, and `Break-Even`.
  * `Delay_Severity`: Segmented shipping variance into `On Time / Early`, `Minor Delay (1-2 Days)`, and `Severe Delay (3+ Days)` using `np.select`.
  * `Discount_Tier`: Grouped discount rates into four actionable brackets (`0%`, `1%-10%`, `11%-20%`, `20%+`) to isolate margin erosion.
* Exported a clean `UTF-8-SIG` dataset (`PowerBI_SupplyChain_Master.csv`) for Power BI ingestion.

### Step 3: Power BI Data Modeling, DAX & Custom UI Design

* Created a dedicated `_Measures` table housing **12 custom DAX measures** 
#### Key DAX Measures (`_Measures` Table)
```dax
// Executive & Financial KPIs
Total Orders = DISTINCTCOUNT('PowerBI_SupplyChain_Master'[Order_Id])
Total Gross Sales = SUM('PowerBI_SupplyChain_Master'[Gross_Sales])
Total Net Profit = SUM('PowerBI_SupplyChain_Master'[Net_Profit])
Revenue Leakage = CALCULATE(SUM('PowerBI_SupplyChain_Master'[Gross_Sales]), 'PowerBI_SupplyChain_Master'[Is_Revenue_Leakage] = 1)

// Logistics & SLA Performance
Late Delivery Rate % = AVERAGE('PowerBI_SupplyChain_Master'[Is_Late_Delivery])
Avg Actual Shipping Days = AVERAGE('PowerBI_SupplyChain_Master'[Actual_Shipping_Days])
Avg Scheduled Shipping Days = AVERAGE('PowerBI_SupplyChain_Master'[Scheduled_Shipping_Days])
Avg Shipping Variance = AVERAGE('PowerBI_SupplyChain_Master'[Shipping_Variance_Days])
Severe Delay Rate % = DIVIDE(CALCULATE(COUNTROWS('PowerBI_SupplyChain_Master'), 'PowerBI_SupplyChain_Master'[Delay_Severity] = "Severe Delay (3+ Days)"), COUNTROWS('PowerBI_SupplyChain_Master'), 0)

// E-Commerce Funnel & Conversion
Total Page Views = SUM('PowerBI_SupplyChain_Master'[Total_Page_Views])
Total Cart Clicks = SUM('PowerBI_SupplyChain_Master'[Add_To_Cart_Clicks])
Avg Cart Conversion % = AVERAGE('PowerBI_SupplyChain_Master'[Cart_Conversion_Rate_Pct])
```
* Designed custom **1920x1080 Full HD card-grid PNG background layouts** and manually styled transparent visuals, typography (`Segoe UI`), and a consistent navy/coral color palette (`#1E293B` & `#E05A5A`) across all three pages.

---

## 💡 Key Insights & Business Recommendations

1. **Cap Aggressive Discounting (`20%+` Tier):** Orders with discounts exceeding 20% consistently pushed net margins into negative territory. **Recommendation:** Implement automated margin-floor approval rules before applying >15% discounts on low-margin categories.
2. **Renegotiate Underperforming Shipping SLAs:** Specific shipping modes accounted for a disproportionate share of `Severe Delays (3+ Days)`. **Recommendation:** Audit carrier contracts in high-variance regions and adjust customer-facing delivery estimates to reduce SLA penalties.
3. **Optimize High-Traffic, Low-Margin Categories:** Several high-view categories showed strong cart additions but negative net profit due to combined discounting and return/leakage rates. **Recommendation:** Bundle low-margin items with high-margin accessories to lift average order profitability.

---

## 📂 Repository Structure
```text
├── Supply_Chain_Revenue_Leakage_Dashboard.pbix   # Interactive 3-page Power BI report
├── SupplyChain_Data_Cleaning_FE.ipynb            # Python ETL & feature engineering notebook
├── Backgrounds/                                  # Custom 1920x1080 PNG card-grid layouts
│   ├── Bg_Ecommerce_Funnel.png
│   ├── Bg_Executive_Revenue_leakage.png
│   └── Bg_Logistics_layout.png
├── screenshots/                                  # High-res dashboard exports
│   ├── page1_executive_overview.png
│   ├── page2_logistics_delays.png
│   └── page3_ecommerce_funnel.png
└── README.md
```

---

## 🚀 How to Run This Project Locally
1. Clone this repository:
   ```bash
   git clone https://github.com/guptanaman00644-pixel/Supply-Chain-Revenue-Leakage-Analytics.git

   ```
2. Open `Supply_Chain_Revenue_Leakage_Dashboard.pbix` in **Microsoft Power BI Desktop** (no external database connection required—the cleaned data model is embedded).
3. *(Optional)* Run `SupplyChain_Data_Cleaning_FE.ipynb` in Jupyter Notebook to reproduce the data cleaning and feature engineering pipeline.
