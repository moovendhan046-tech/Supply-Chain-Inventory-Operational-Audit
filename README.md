# Supply-Chain-Inventory-Operational-Audit
End-to-end SQL &amp; Power BI operational audit of 91,000+ supply chain records identifying unfulfilled demand revenue gaps, excess safety stock, and working capital concentration.


# Supply Chain & Inventory Operational Audit (SQL & Power BI)

![Supply Chain & Inventory Operational Audit Dashboard]

## 📌 Business Problem
Analyzed **91,000+ supply chain records** across multiple SKUs, warehouses, suppliers, and regions using **MySQL** and **Power BI** to uncover revenue leaks from unfulfilled demand, audit safety-stock reorder thresholds, evaluate working capital concentration, and measure supplier lead-time efficiency.

---

## 🔍 Key Findings & Operational Insights

1. **Unfulfilled Demand & Revenue Gap:**
   * Identified **$500.93K** in missed revenue across **27.50K unfulfilled units** among the top revenue-leaking SKU-region pairs where actual `Units_Sold` fell short of `Demand_Forecast` (led by **SKU_38** in the South region).
2. **Over-Buffered Reorder Points (Zero Stockouts at High Holding Cost):**
   * Data auditing revealed **zero recorded stockout events** (`Stockout_Flag = 0`) because current reorder points are set more than **2x higher** than required lead-time safety stock (averaging **289 excess buffer units** per top SKU, e.g., **SKU_7** holding a 396-unit reorder point against a 92-unit lead-time requirement).
3. **Working Capital Concentration & Healthy Turnover:**
   * Inventory turnover remains healthy across warehouses (under **30 days of supply**, averaging ~26–29 days), preventing long-term dead stock. However, working capital is heavily concentrated in top SKU-warehouse pairs—led by **SKU_1 (WH_5)** with **$10,616** in average daily tied-up capital.
4. **Promotional Resilience:**
   * Promotional campaigns successfully increased average daily sales volume across regions while maintaining a **0% stockout rate**, confirming that current buffer levels absorb promotional demand spikes without stock depletion.
5. **Supplier Lead-Time & Forecast Volatility:**
   * Ranked regional suppliers using `RANK()` window functions (average lead times ranging from **7.1 to 8.5 days**) and isolated high-volatility SKUs (**up to 65.0% daily forecast error** on **SKU_3**) driving unnecessary safety-stock inflation.

---

<img width="702" height="500" alt="image" src="https://github.com/user-attachments/assets/71205830-4cdf-46ae-b017-39cde372ac81" />


## 💡 Actionable Recommendations
* **Recalibrate Reorder Points:** Gradually reduce inflated safety-stock buffers on over-buffered SKUs (such as **SKU_7** and **SKU_27**) closer to actual lead-time demand to free up working capital and warehouse capacity without risking stockouts.
* **Prioritize Stock Allocation for High-Leak SKUs:** Increase replenishment frequency for **SKU_38**, **SKU_40**, and **SKU_31** in high-demand regions to capture missed revenue opportunities.
* **Refine Demand Forecasting Models:** Audit forecasting parameters for top high-error SKUs (**SKU_3**, **SKU_21**) to reduce day-to-day forecast variance and prevent over-purchasing.

---

## 🛠️ Tools & Technical Skills Demonstrated
* **Database & Data Engineering (MySQL):** Bulk data ingestion (`LOAD DATA INFILE`), schema validation, edge-case auditing, and data type normalization across 91,000+ rows.
* **Advanced SQL:** Common Table Expressions (`CTEs`), Window Functions (`RANK() OVER PARTITION BY`), Conditional Aggregation (`CASE WHEN`), `HAVING` threshold filtering, and `NULLIF` safe division.
* **Business Intelligence (Power BI):** Interactive KPI cards, dual-axis combo charts, stacked variance bars, and multi-slicer regional/warehouse filtering.

---

## 📂 Repository Structure
* `README.md` — Executive summary, key metrics, and business recommendations.
* `supply_chain_operational_audit.sql` — Complete SQL script containing all 6 operational audit queries.
* `dashboard_preview.png` — High-resolution export of the interactive Power BI Executive Dashboard.
* `results/` — Exported CSV outputs from each SQL query.
