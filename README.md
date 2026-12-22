# International Breweries: Profit, Brand & Country Analytics (2017-2019)

**Author:** Grace Eneh Ogwuche  
**Tools:** PostgreSQL (`ib_project` schema), Python (Validation & Visualisation), Executive Reporting  
**Dataset:** `international_breweries.csv` - 1,047 sales records across 5 West African countries, 7 brands, and 11 sales representatives (2017-2019).

---

## 📌 Project Overview
**International Breweries** operates across five West African countries grouped into two territories: **Anglophone** (Nigeria, Ghana) and **Francophone** (Benin, Senegal, Togo). Ahead of annual planning, the Territory Management Team requested an evidence-based review of three years of sales data to answer 20 business questions, test three long-held commercial beliefs, and define a single monthly metric to maximise profit and prevent losses.

---

## 🧹 Data Validation & Key Analytical Decisions
All **1,047 rows and 13 columns** were audited row-by-row in SQL (`Q24`-`Q26`) and cross-checked in Python with zero missing values or duplicate IDs:

* **Reconciled `cost` vs. Sales Value:** Row-level checks proved `cost = unit_price × quantity` in all 1,047 records (rather than `plant_cost × quantity`), confirming that `cost` represents **gross sales value**. Production cost is derived as `plant_cost × quantity`, and `profit` reconciles exactly as `(unit_price - plant_cost) × quantity`.
* **Scoped Regional Analysis to Nigeria:** The `region` column contained Nigerian geopolitical zones (`Southeast`, `northcentral`, `northeast`, `northwest`, `southsouth`, `west`) across all five countries. Regional breakdowns were strictly scoped to Nigeria's 210 records.
* **Flagged Uneven Sales Recording:** Recorded sales declined from **374** (2017) to **360** (2018) to **313** (2019), with monthly counts ranging from 18 to 47. Totals are evaluated alongside sale counts and profit per sale.

---

## 📊 Key Findings

| Metric / Dimension | Headline Result | Business Context |
| :--- | :--- | :--- |
| **Total Profit (2017–2019)** | **105,587,420** (~105.59M) | Declined 22.0% from 2017 (38.50M) to 2019 (30.02M). |
| **Territory Split** | **Francophone 59.9%** vs. **Anglophone 40.1%** | Driven by country count (3 vs. 2); per-country average is nearly identical (~21.1M). |
| **Top Profit Brands** | **Castle Lite (34.61M)** & **Budweiser (31.57M)** | Deliver **62.7% of total profit** from just **28.6% of units sold**. |
| **Top 2019 & Q4 Country** | **Ghana (7.14M in 2019; 2.05M in Q4)** | Fastest 2019 growth (+6.7%), driven by higher recorded sales activity (77 sales). |
| **Weakest 2019 Market** | **Nigeria (4.81M in 2019; 40.3% margin)** | Profit fell 44% since 2017 as premium brand share dropped from 35% to 18%. |
| **Top Consumption Market** | **Senegal (180,928 units; 20.3% share)** | Demand is evenly spread across all 5 countries (19.7% to 20.3%). |

### Testing the Territory Team's Three Beliefs
1. *"Anglophone territories contribute most of the profit"* → **Not supported.** Francophone earned 63.20M vs. 42.39M for Anglophone, and per-country averages are virtually tied (21.07M vs. 21.19M).
2. *"The most expensive brands are the biggest profit earners"* → **Partly supported.** Castle Lite (price 450, profit/unit 270) out-earns Budweiser (price 500, profit/unit 250), and Beta Malt (price 150, profit/unit 70) out-earns Hero and Trophy (price 200, profit/unit 50).
3. *"A few countries drive most of the consumption"* → **Not supported.** Every country accounts for 19.7% to 20.3% of total units sold.

---

## 🎯 Operating Metric & Recommendations

### Primary Metric to Track: **Monthly Profit Margin (%)**
> $$\text{Profit Margin (\%)} = \frac{\text{Total Profit}}{\text{Total Sales Value}} \times 100$$
* **Three-Year Benchmark:** **43.65%** (2019 dipped to **42.69%**, representing **677,137** in margin leakage).
* **Traffic-Light Thresholds:**
  * 🟢 **Green ($\ge 43.7\%$):** Hold course.
  * 🟡 **Amber ($40.0\% - 43.7\%$):** Review country brand mix.
  * 🔴 **Red ($< 40.0\%$):** Investigate immediately and quantify margin leakage.

### Strategic Recommendations
1. **Make Premium Brand Mix the Main Profit Lever:** Set country-level monthly targets for Castle Lite (60% margin) and Budweiser (50% margin). Shifting 1 unit from Hero/Trophy (50 profit/unit) to Castle Lite/Budweiser (250-270 profit/unit) adds **200–220 in profit**.
2. **Allocate Effort by Country & Brand, Not Territory:** Use country margin and mix—not territory totals-to guide commercial focus.
3. **Launch a Nigeria Recovery Plan:** Prioritise Castle Lite and Budweiser distribution in Nigeria, where profit fell 44%, and Budweiser dropped to just 6 sales in 2019.
4. **Replicate Ghana's Sales Activity & Improve Mix:** Audit Ghana's sales visit cadence (77 sales in 2019) while steering Ghana's malt drinkers toward higher-margin Beta Malt (46.7% vs. 40.0% for Grand Malt).
5. **Standardise Data Capture:** Rename `cost` to `sales_value`, add actual production cost and currency fields, fix non-Nigerian `region` labels, and enforce consistent monthly sales recording.

---

## 📁 Repository Structure
* `sql/international_breweries_analysis.sql` - PostgreSQL queries (`Q1`–`Q27`) answering all 20 brief questions, data validation checks, and profit margin KPI calculations.
* `reports/International_Breweries_Analytics_Report.pdf` - Full 51-page technical report with methodology, charts, and SQL appendix.
* `presentation/International_Breweries_Presentation.pdf` - 10-slide executive deck prepared for the Territory Management Team.
