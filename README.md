# Supply Chain & Inventory Operational Audit (SQL & Power BI)

![Supply Chain & Inventory Operational Audit Dashboard]

## 📌 Business Problem
Analyzed **91,000+ supply chain records** across multiple SKUs, warehouses, suppliers, and regions using **MySQL** and **Power BI** to uncover revenue leaks from unfulfilled demand, audit safety-stock reorder thresholds, evaluate working capital concentration, and measure supplier lead-time efficiency.

---

## 📊 Dashboard Overview & Key Findings

The **Supply Chain & Inventory Operational Audit** dashboard summarizes findings from 91,000+ warehouse, demand, and supplier records into four headline KPIs, interactive slicers, and four operational visuals:

### 1. Top-Row Executive KPIs
* **Total Capital Tied Up (Top 10 SKU-Warehouses): 61.19K** — Combined average daily inventory value locked across the top capital-heavy SKU-warehouse pairs.
* **Missed Units: 27.50K** — Total unfulfilled customer demand volume across the top 10 revenue-leaking SKU-region pairs.
* **Total Excess Buffer Units (Top 10 SKUs): 2,654** — Combined surplus units held above required lead-time safety stock across the top 10 over-buffered SKUs.
* **Lost Revenue: 500.93K** — Total missed revenue across the top 10 revenue-leaking SKU-region pairs where actual sales fell short of forecasted demand.

### 2. Visual 1 (Top Left): Lost Revenue and Missed Units by SKU ID
* **What it shows:** A dual-axis combo chart ranking the top 10 SKUs by missed revenue (bars) alongside missed unit volume (line), filtered by **Region** (`South` active in view).
* **Key Takeaway:** In the **South** region, **SKU_38** leads unfulfilled demand with **16.2K** in lost revenue (**583** missed units), followed by **SKU_40** (**13.2K**) and **SKU_11** (**13.0K**), pinpointing where replenishment should be prioritized.

### 3. Visual 2 (Top Right): Avg Cash Tied Up vs. Days of Supply
* **What it shows:** A dual-axis combo chart comparing daily working capital locked in stock (bars) against inventory turnover speed (`days_of_supply` line), filtered by **Warehouse** (`WH_5` active in view).
* **Key Takeaway:** Within **WH_5**, capital concentration is led by **SKU_1** (**10,616** tied up; **26.8** days of supply) and **SKU_21** (**10,557** tied up; **26.0** days of supply). Across all top items, inventory remains under **30 days of supply**, confirming healthy turnover without long-term dead stock.

### 4. Visual 3 (Bottom Left): Excess Buffer Units vs. Required Safety Stock
* **What it shows:** A stacked horizontal bar chart comparing each SKU's surplus buffer units against its required lead-time safety stock (totaling the current reorder point).
* **Key Takeaway:** Explains why the dataset recorded **zero stockouts** (`Stockout_Flag = 0`): reorder points are set more than **2x to 3x higher** than required lead-time demand—led by **SKU_7** (**304** excess units above its **92**-unit requirement, totaling a **396**-unit reorder point).

### 5. Visual 4 (Bottom Right): Avg Lead Time by Supplier ID
* **What it shows:** A trend line chart ranking suppliers from longest to shortest average delivery lead time in days, filtered by **Region** (`East` active in view).
* **Key Takeaway:** In the **East** region, average supplier turnaround ranges from **8.5 days** (**SUP_4**, **SUP_8**) down to **7.1 days** (**SUP_5**), giving procurement teams clear visibility into regional supplier speed when adjusting reorder windows.

*(Additional SQL audits in the script also confirmed **0% stockout rates during promotional campaigns** and isolated SKUs with up to **65.0% daily forecast error**.)*

---

<img width="702" height="500" alt="image" src="https://github.com/user-attachments/assets/ecc29596-dc84-4eb9-bc8d-9bdff607daa6" />



## 💡 Actionable Recommendations
* **Recalibrate Reorder Points:** Gradually reduce inflated safety-stock buffers on over-buffered SKUs (**SKU_7**, **SKU_27**) closer to actual lead-time demand to free up working capital and warehouse space without risking stockouts.
* **Prioritize Stock Allocation for High-Leak SKUs:** Increase replenishment frequency for **SKU_38**, **SKU_40**, and **SKU_11** in high-demand regions like **South** to capture missed revenue opportunities.
* **Refine Demand Forecasting Models:** Audit forecasting parameters for high-volatility SKUs (**SKU_3**) to reduce day-to-day forecast variance and prevent over-purchasing.

---

## 🛠️ Tools & Technical Skills Demonstrated
* **Database & Data Engineering (MySQL):** Bulk data ingestion (`LOAD DATA INFILE`), schema validation, edge-case auditing, and data type normalization across 91,000+ rows.
* **Advanced SQL:** Common Table Expressions (`CTEs`), Window Functions (`RANK() OVER PARTITION BY`), Conditional Aggregation (`CASE WHEN`), `HAVING` threshold filtering, and `NULLIF` safe division.
* **Business Intelligence (Power BI):** Interactive KPI cards, dual-axis combo charts, stacked variance bars, and multi-slicer regional/warehouse filtering.

---

## 📂 Repository Structure
* `README.md` — Executive summary, visual walkthrough, and business recommendations.
* `supply_chain_operational_audit.sql` — Complete SQL script containing all 6 operational audit queries.
* `dashboard_preview.png` — High-resolution export of the interactive Power BI Executive Dashboard.
* `results/` — Exported CSV outputs from each SQL query.
