# PharmaCare-Sales-and-Inventory-Analysis
Investigation of sales of specific medicines over months and years.
# Pharma Care Sales & Inventory Analysis

# Pharma Care Sales & Inventory Analysis

**An End-to-End Data Analytics Project Using SQL, Power BI & Business Intelligence**

## Project Overview

This project analyzes historical pharmaceutical sales data to identify medicine demand patterns, seasonal trends, customer purchasing behavior, and inventory management opportunities.

Using SQL for data analysis and Power BI for interactive visualization, I explored pharmacy sales performance across four different time granularities: monthly, weekly, daily, and hourly.

The objective was to transform raw pharmaceutical sales data into actionable business insights that could help pharmacy management improve inventory planning, reduce stockouts, optimize staffing schedules, and make data-driven procurement decisions.

## Business Objectives

The analysis focuses on answering the following business questions:

- Which medicine categories contribute the most to overall sales?
- How does medicine demand change across different months and seasons?
- Which days of the week generate the highest and lowest sales?
- During which hours does the pharmacy experience peak demand?
- Which medicines experience frequent zero-sale days?
- How can inventory levels be optimized based on demand patterns?
- Which products require high-priority stock management?

## Dataset Description

The dataset consists of four tables, each representing pharmaceutical sales at a different time granularity.

| Table | Description |
|---|---|
| `salesmonthly` | Monthly medicine sales and seasonal demand patterns |
| `salesweekly` | Weekly sales trends and performance |
| `salesdaily` | Daily medicine sales and zero-sale day analysis |
| `saleshourly` | Hourly sales patterns and peak demand periods |

The analysis covers eight pharmaceutical categories:

| Drug Code | Medicine Category |
|---|---|
| N02BE | Paracetamol / Fever & Pain Relief |
| N05B | Diazepam / Anxiolytics |
| R03 | Salbutamol / Respiratory |
| M01AB | Diclofenac / Anti-inflammatory |
| M01AE | Ibuprofen / Anti-inflammatory |
| N02BA | Aspirin / Pain Relief |
| R06 | Cetirizine / Antihistamines |
| N05C | Zolpidem / Hypnotics |

## Tools & Technologies

- **MySQL:** Data querying, aggregation, trend analysis, and business insight generation.
- **Microsoft Power BI:** Interactive dashboards, data visualization, and business reporting.
- **SQL:** GROUP BY, aggregate functions, conditional filtering, date-based analysis, and comparative analysis.
- **Data Analytics:** Exploratory analysis, seasonal analysis, demand analysis, and inventory optimization.
- **Business Intelligence:** KPI monitoring and data-driven business recommendations.

## Analysis & Key Business Insights

### 1. Monthly Sales & Seasonal Analysis

Analyzed monthly sales to identify seasonal fluctuations and changes in medicine demand.

**Key Findings:**

- N02BE (Paracetamol) is the highest-performing category throughout the year, with average monthly sales ranging from approximately 610 to 1,276 units.
- Fever and respiratory medicines experience increased demand during autumn and winter (October–March).
- N02BE reaches its highest average monthly demand in October (1,276.2 units) and December (1,223.9 units).
- R03 (Respiratory medicines) also experiences its highest demand in December.
- R06 (Antihistamines) shows a seasonal increase during spring, particularly in March and April.
- N05C (Sleep/Sedative medicines) consistently records the lowest sales volume.

**Business Recommendation:**

Increase inventory buffers for fever and respiratory medicines before the winter season, while preparing additional antihistamine stock ahead of spring.

### 2. Weekly & Daily Sales Analysis

Examined purchasing behavior across different days of the week to understand changes in demand.

**Key Findings:**

- OTC fever and pain relief medicines experience stronger weekend demand.
- N02BE (Paracetamol) records its highest average daily sales on Saturday and Sunday.
- N05B (Anxiolytics) shows stronger weekday demand, particularly on Wednesday.
- N05C (Sedatives) also experiences higher demand during weekdays.
- R03 (Respiratory medicines) maintains relatively consistent demand throughout the week.
- Thursday generally shows comparatively lower sales across several pain-relief categories.

**Business Recommendation:**

Prioritize replenishment of fast-moving OTC medicines before the weekend. Maintain appropriate pharmacist coverage during weekdays to support prescription-related demand.

### 3. Hourly Sales Analysis

Analyzed hourly sales patterns to identify peak customer demand periods and optimize pharmacy operations.

**Key Findings:**

- The primary sales peak occurs between 10:00 AM and 2:00 PM.
- 1:00 PM records the highest average hourly demand for N02BE, reaching approximately 5.08 units per hour.
- N05B and R03 experience increased demand around midday.
- A secondary demand increase occurs between 7:00 PM and 8:00 PM.
- Sales activity begins around 8:00 AM and declines significantly after 8:00 PM.

**Business Recommendation:**

Allocate additional cashier and pharmacist coverage during peak hours (10:00 AM–2:00 PM), with additional operational support during the evening rush.

Schedule inventory audits and administrative activities during quieter afternoon hours.

### 4. Yearly Sales Performance

Evaluated annual sales performance to identify long-term growth patterns and unusual fluctuations.

**Key Findings:**

- Total sales increased from 21,385.50 in 2014 to 25,517.70 in 2016.
- The pharmacy experienced approximately 19.3% growth between 2014 and 2016.
- Sales dropped by approximately 35.3% in 2017 compared with 2016.
- Performance recovered in 2018, reaching 23,034.06.
- 2019 contains only ten months of data, making direct annual comparisons misleading.

**Business Recommendation:**

Investigate the unusual decline in 2017 to identify potential supply disruptions, operational changes, or missing sales records.

Use average monthly sales alongside annual totals when evaluating incomplete years.

### 5. ABC Analysis & Inventory Prioritization

Applied the Pareto Principle (80/20 Rule) to classify pharmaceutical categories according to their contribution to total sales volume.

**Key Findings:**

| Classification | Drug Categories | Cumulative Sales Share |
|---|---|---:|
| Class A | N02BE, N05B, R03 | 73.12% |
| Class B | M01AB, M01AE, N02BA | 21.10% |
| Class C | R06, N05C | 5.78% |

- N02BE alone contributes 49.36% of total sales volume.
- N05B and R03 are the other major contributors.
- Class A products require higher inventory priority because of their substantial contribution to overall sales.
- Class C products require more controlled purchasing to avoid unnecessary inventory costs.

**Business Recommendation:**

Implement higher safety stock levels and regular reorder monitoring for Class A categories. Use lean replenishment strategies for slow-moving products, particularly N05C.

### 6. Zero-Sale Day Analysis

Analyzed days when individual medicine categories recorded zero sales to understand product movement and potential inventory availability issues.

**Key Findings:**

- N02BE records very few zero-sale days, indicating consistently high demand.
- N05C records significantly more zero-sale days, confirming its relatively low sales frequency.
- Some medicine categories experience higher zero-sale frequencies on Thursday and Sunday.
- R03 experiences periods of low or zero demand during warmer seasons despite its strong overall sales contribution.

**Business Recommendation:**

Review zero-sale patterns alongside inventory and store operating records to distinguish between actual stockouts, seasonal demand fluctuations, and non-operating days.

Adopt demand-based replenishment for slow-moving products and investigate recurring zero-sale patterns in high-demand categories.

### 7. Product & Therapeutic Category Analysis

Combined sales information with pharmaceutical product metadata to understand demand across different therapeutic categories.

**Key Findings:**

- Paracetamol (N02BE) is the dominant category, accounting for approximately 63,005 units in the normalized product analysis.
- Diazepam (N05B) and Salbutamol (R03) represent the next major demand categories.
- Combined pain-management categories (M01AB, M01AE, and N02BA) contribute substantial sales volume.
- Cetirizine (R06) shows seasonal allergy-related demand.
- Zolpidem (N05C) remains a low-volume category.

**Business Recommendation:**

Prioritize high-demand therapeutic categories in inventory planning while maintaining controlled stock levels for low-turnover products.

## Power BI Dashboard

Developed an interactive Power BI dashboard to present pharmaceutical sales performance and inventory-related insights in a centralized visual report.
Here is the Dashboard:
<img width="1344" height="750" alt="image" src="https://github.com/user-attachments/assets/bd6b7b9e-e2dc-47e6-bf1b-f95fa8405cd6" />


- **Sales by Day:** Compares sales performance across weekdays.
- **Highest Sales Days:** Highlights dates with the highest recorded sales.
- **Seasonal Sales Analysis:** Visualizes seasonal differences in medicine demand.
- **Sales by Month:** Compares monthly sales performance.
- **Zero-Sale Day Analysis:** Identifies dates and patterns associated with zero sales.
- **Medicine Category Filter:** Allows users to explore individual pharmaceutical categories.
- **Drug-Level Analysis:** Supports exploration of medicine codes and their associated sales information.

The dashboard enables users to explore sales patterns, compare product performance, and identify potential inventory management issues through interactive filtering and visualizations.

## Overall Business Recommendations

Based on the analysis, the following strategies can help improve pharmacy operations:

1. **Seasonal Inventory Planning:** Increase safety stock for fever and respiratory medicines before autumn and winter.
2. **Weekend Replenishment:** Ensure fast-moving OTC medicines are adequately stocked before Saturday and Sunday.
3. **ABC-Based Inventory Control:** Prioritize Class A products while reducing unnecessary investment in slow-moving categories.
4. **Demand-Based Procurement:** Use historical sales patterns to establish more effective reorder points.
5. **Staff Scheduling Optimization:** Allocate additional operational resources during peak hours.
6. **Zero-Sale Monitoring:** Investigate recurring zero-sale patterns to distinguish stock availability problems from genuine demand fluctuations.
7. **Yearly Performance Monitoring:** Track long-term sales trends and investigate unusual changes in performance.

## Project Outcomes

This project demonstrates how SQL-based analysis and Power BI visualization can be combined to:

- Identify high-performing and low-performing pharmaceutical categories.
- Understand seasonal, weekly, daily, and hourly demand patterns.
- Apply ABC analysis for inventory prioritization.
- Identify zero-sale patterns and potential stock availability issues.
- Develop actionable recommendations for procurement, inventory planning, and pharmacy operations.
- Convert raw sales data into meaningful business intelligence.

## Skills Demonstrated

`SQL` `MySQL` `Power BI` `Data Analysis` `Business Intelligence` `Exploratory Data Analysis` `Sales Analysis` `ABC Analysis` `Inventory Optimization` `Data Visualization` `KPI Analysis` `Business Reporting`

---

**Project Focus:** Pharmaceutical Sales Analysis | Inventory Optimization | Business Intelligence

**Tools:** MySQL + Microsoft Power BI
