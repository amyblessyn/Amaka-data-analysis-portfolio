
# Rita Sales Enterprise | Sales Performance Analysis

![Excel](https://img.shields.io/badge/Microsoft-Excel-217346)
![Data Analysis](https://img.shields.io/badge/Data-Analysis-0078D4)
![Business Intelligence](https://img.shields.io/badge/Business-Intelligence-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Project Author

**Amaka Blessing Ejibendu**

AI Prompt Engineering & Automation Engineer | Data Analyst | UI/UX Designer

## Project Overview

Rita Sales Enterprise is an interactive Excel-based sales performance analysis project designed to transform historical sales records into meaningful business intelligence.

The project examines revenue, gross profitability, product performance, customer demographics, seasonal trends and purchasing patterns using a training dataset containing 113,036 records.

The original dashboard was subsequently enhanced with dynamic KPI cards, improved analytical labels, gross profit margin calculations, interactive filter verification and documented business recommendations.

---

## Final Enhanced Dashboard

![Enhanced Sales Dashboard](screenshots/05-enhanced-sales-dashboard.png)

---

## Business Objectives

- Evaluate overall sales revenue and profitability.
- Identify high-performing product categories and subcategories.
- Analyse customer demographic contributions to profit.
- Investigate seasonal and weekday sales patterns.
- Monitor historical profitability trends.
- Support data-driven operational and marketing decisions.

---

## Dataset Overview

| Attribute | Description |
|---|---|
| Dataset source | Training exercise |
| Total source records | 113,036 |
| Original data fields | 9 |
| Reporting period | January 2011 – July 2016 |
| Product categories | 3 |
| Product subcategories | 17 |
| Primary analysis tool | Microsoft Excel |

### Original Data Fields

- Date
- Customer Age
- Customer Gender
- Product Category
- Subcategory
- Product
- Order Quantity
- Unit Cost
- Unit Price

---

## Tools and Technologies

- Microsoft Excel
- PivotTables
- PivotCharts
- Advanced Excel formulas
- Data transformation
- Interactive slicers
- Date timeline filtering
- KPI dashboards
- Business intelligence
- Data quality validation

---

## Analytical Workflow

```mermaid
flowchart TD
    A[Original Sales Dataset] --> B[Data Quality Assessment]
    B --> C[Data Preparation and Transformation]
    C --> D[Revenue, Cost and Profit Calculations]
    D --> E[PivotTable Analysis]
    E --> F[Interactive Dashboard]
    F --> G[Filtered KPI Verification]
    G --> H[Business Insights and Recommendations]
```

---

## Data Preparation and Transformation

The original dataset was prepared for analysis by deriving additional analytical fields:

- Day of the week
- Month
- Year
- Season
- Customer age group
- Total cost
- Total revenue
- Gross profit

Customer gender labels were standardized for reporting and visualization.

![Data Transformation](screenshots/07-data-transformation-and-calculations.png)

### Core Calculations

| Metric | Calculation |
|---|---|
| Total cost | Order quantity × Unit cost |
| Revenue | Order quantity × Unit price |
| Gross profit | Revenue − Total cost |
| Gross profit margin | Gross profit ÷ Revenue × 100 |

---

## Verified Business Performance

| Key Performance Indicator | Result |
|---|---:|
| Total sales records | 113,036 |
| Total units sold | 1,345,316 |
| Total cost | $53,049,908 |
| Total revenue | $95,176,318 |
| Total gross profit | $42,126,410 |
| Gross profit margin | 44.26% |

The aggregate revenue, cost and gross profit results were independently recalculated from the original source data and reconciled against the workbook's PivotTable totals.

---

## Product Category Performance

| Product Category | Revenue | Gross Profit |
|---|---:|---:|
| Bikes | $69,208,196 | $27,945,338 |
| Accessories | $16,712,646 | $10,457,031 |
| Clothing | $9,255,476 | $3,724,041 |
| **Total** | **$95,176,318** | **$42,126,410** |

Bikes contributed approximately 66.34% of overall gross profit, making them the leading category by profitability.

---

## Key Analytical Findings

| Analysis Area | Finding |
|---|---|
| Most profitable product category | Bikes |
| Most profitable subcategory | Road Bikes — $14,172,643 |
| Highest recorded annual gross profit | 2015 — $9,909,624 |
| Most profitable season | Spring — $11,713,649 |
| Most profitable weekday | Saturday — $6,216,412 |
| Leading customer age group | Adults — $19,451,060 |

Seasonal and weekday results represent aggregate historical profitability rather than normalized demand rates.

---

## Dashboard Features

### Dynamic KPI Cards

The enhanced dashboard contains five linked performance indicators:

1. Units Sold
2. Total Cost
3. Total Revenue
4. Gross Profit
5. Gross Profit Margin

Excel helper formulas connect the KPI cards to their respective PivotTable results, allowing the displayed figures to change when associated filters are applied.

![Dynamic KPI Formulas](screenshots/09-dynamic-kpi-formulas.png)

### Interactive Filtering

The dashboard supports:

- Season slicers
- Date timeline filtering
- Dynamic PivotTable calculations
- Interactive chart updates

---

## Functional Testing and Validation

### Season Filter Test — Spring

Expected reconciled results:

| Metric | Value |
|---|---:|
| Units sold | 355,267 |
| Total cost | $14,833,155 |
| Revenue | $26,546,804 |
| Gross profit | $11,713,649 |
| Gross profit margin | 44.12% |

![Season Filter Verification](screenshots/02-dynamic-kpi-season-filter-test.png)

### Date Timeline Test — 2015

Expected reconciled results:

| Metric | Value |
|---|---:|
| Units sold | 289,517 |
| Total cost | $12,495,428 |
| Revenue | $22,405,052 |
| Gross profit | $9,909,624 |
| Gross profit margin | 44.23% |

![Date Timeline Verification](screenshots/03-dynamic-kpi-date-filter-test.png)

---

## Before and After Enhancement

### Original Dashboard

![Original Dashboard](screenshots/01-original-sales-dashboard.png)

### Enhanced Dashboard

![Enhanced Dashboard](screenshots/05-enhanced-sales-dashboard.png)

| Original Implementation | Enhanced Implementation |
|---|---|
| Manually entered KPI cards | Dynamically linked KPI cards |
| Four KPI indicators | Five KPI indicators |
| Quantity displayed as currency | Correct numeric quantity formatting |
| No gross profit margin KPI | Dynamic gross profit margin |
| General chart titles | More precise analytical chart titles |
| Limited documented recommendations | Dedicated business insights worksheet |
| Limited testing documentation | Documented filter verification |
| Basic author attribution | Professional author attribution |

---

## Data Quality Assessment

| Validation Check | Result |
|---|---|
| Source record count | 113,036 |
| Missing values in original fields | None identified |
| Revenue reconciliation | Passed |
| Total cost reconciliation | Passed |
| Gross profit reconciliation | Passed |
| Additional identical-looking records | 1,178 — retained for review |

Identical-looking records were retained because the dataset does not contain unique transaction identifiers that would reliably establish whether they represent genuine duplicate transactions.

---

## Business Recommendations

1. Prioritize stock monitoring for high-performing bicycle categories.
2. Evaluate product profitability alongside sales revenue.
3. Assess seasonal demand using comparable reporting periods.
4. Consider aligning staffing and promotional activities with weekend demand.
5. Develop targeted marketing strategies based on customer demographic insights.
6. Introduce unique transaction identifiers to improve data quality controls.

![Business Insights](screenshots/04-business-insights-and-recommendations.png)

---

## Project Limitations

- The project uses a training exercise dataset.
- The 2016 records end in July and should not be interpreted as complete full-year results.
- Gross profit excludes operating expenses not supplied in the dataset.
- Unique customer and transaction identifiers are unavailable.
- Business recommendations represent analytical suggestions, not measured commercial outcomes.
- Public redistribution of the complete source dataset remains subject to its original permissions.

---

## My Role and Technical Contributions

My work on this project included:

- Data preparation and transformation.
- Excel formula implementation.
- PivotTable and PivotChart development.
- Interactive dashboard design.
- Dynamic KPI integration.
- Data quality assessment.
- Calculation reconciliation.
- Dashboard enhancement and functional testing.
- Business insight interpretation.
- Professional documentation.

---

## Project Files

- [Dashboard folder](dashboards/)
- [Screenshot documentation](screenshots/)

---

## Skills Demonstrated

Data Analysis | Microsoft Excel | Data Cleaning | Data Transformation | Data Visualization | Dashboard Development | Business Intelligence | Analytical Problem-Solving | Data Quality Validation

---

## Project Attribution

Developed and enhanced by **Amaka Blessing Ejibendu** as a professional training-based Data Analysis and Business Intelligence portfolio project.

## Professional Links

- [GitHub Profile](https://github.com/amyblessyn)
- [Professional Portfolio Website](https://amyblessyn.github.io/Amaka-ai-engineering-portfolio/)
- [AI Engineering Portfolio](https://github.com/amyblessyn/Amaka-ai-engineering-portfolio)
