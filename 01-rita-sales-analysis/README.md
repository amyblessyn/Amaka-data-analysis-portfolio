
# Rita Sales Enterprise — Sales Performance Analysis

![Excel](https://img.shields.io/badge/Microsoft-Excel-217346)
![Data Analysis](https://img.shields.io/badge/Data-Analysis-blue)
![Business Intelligence](https://img.shields.io/badge/Business-Intelligence-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

**Developed by Amaka Blessing Ejibendu**

AI Prompt Engineering & Automation Engineer | Data Analyst | UI/UX Designer

## Project Overview

This project demonstrates an end-to-end retail sales analysis using Microsoft Excel to transform historical sales records into actionable business insights through an interactive dashboard.

The dataset was obtained from a training exercise and independently enhanced to demonstrate practical data analysis, business intelligence, dashboard development and analytical validation skills.

## Business Objectives

- Evaluate overall revenue, cost and profitability.
- Identify the most profitable products and customer segments.
- Analyse seasonal and annual sales performance.
- Examine customer demographics and purchasing patterns.
- Develop an interactive dashboard for business decision-making.
- Provide data-driven business recommendations.

## Dataset Overview

| Attribute | Details |
|---|---|
| Sales records | 113,036 |
| Analysis period | January 2011 – July 2016 |
| Original data fields | 9 |
| Transformed data fields | 17 |
| Product categories | 3 |
| Product subcategories | 17 |
| Data source | Training dataset |
| Analysis tool | Microsoft Excel |

## Tools and Technical Skills

- Microsoft Excel
- Data cleaning and transformation
- Exploratory data analysis
- Excel formulas and functions
- Pivot Tables and Pivot Charts
- Slicers and timelines
- Dynamic KPI cards
- Dashboard development
- Data validation
- Business intelligence
- Analytical storytelling

## Analytical Workflow

```mermaid
flowchart TD
    A[Raw Sales Dataset] --> B[Data Quality Assessment]
    B --> C[Data Cleaning and Transformation]
    C --> D[Calculated Fields]
    D --> E[Pivot Table Analysis]
    E --> F[Interactive Dashboard]
    F --> G[Dynamic KPI Validation]
    G --> H[Business Insights]
    H --> I[Strategic Recommendations]
```

## Data Preparation and Transformation

The original sales dataset was examined and transformed to support financial, demographic and time-based analysis.

Additional calculated fields included:

- Day
- Month
- Year
- Season
- Age Group
- Total Cost
- Revenue
- Profit

Financial calculations:

- Total Cost = Order Quantity × Unit Cost
- Revenue = Order Quantity × Unit Price
- Profit = Revenue − Total Cost
- Profit Margin = Profit ÷ Revenue × 100

### Raw Dataset

![Raw Dataset](screenshots/06-raw-sales-dataset.png)

### Transformed Dataset

![Data Transformation](screenshots/07-data-transformation-and-calculations.png)

## Interactive Sales Dashboard

The enhanced dashboard provides an interactive overview of sales performance, profitability, product trends and customer demographics.

![Enhanced Sales Dashboard](screenshots/05-enhanced-sales-dashboard.png)

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Units Sold | 1,345,316 |
| Total Cost | $53,049,908 |
| Total Revenue | $95,176,318 |
| Total Gross Profit | $42,126,410 |
| Gross Profit Margin | 44.26% |

Currency symbols are retained as presented in the original training dataset.

## Product Category Performance

| Category | Revenue | Gross Profit |
|---|---:|---:|
| Bikes | $69,208,196 | $27,945,338 |
| Accessories | $16,712,646 | $10,457,031 |
| Clothing | $9,255,476 | $3,724,041 |

## Key Business Findings

| Performance Indicator | Finding |
|---|---|
| Most profitable product category | Bikes |
| Most profitable subcategory | Road Bikes |
| Road Bikes gross profit | $14,172,643 |
| Highest recorded annual profit | 2015 |
| Highest annual gross profit | $9,909,624 |
| Most profitable season | Spring |
| Spring gross profit | $11,713,649 |
| Most profitable day | Saturday |
| Saturday gross profit | $6,216,412 |
| Most profitable age group | Adults |
| Adult customer gross profit | $19,451,060 |

Bikes contributed approximately 66.34% of total gross profit, making the category a significant driver of overall profitability.

## Pivot Table Analysis

Pivot Tables were used to aggregate, compare and analyse business performance across products, customer demographics and time periods.

![Pivot Table Analysis](screenshots/08-pivot-table-analysis.png)

## Dynamic KPI Development

The original dashboard was enhanced by connecting KPI cards to Pivot Table calculations.

The five dynamic performance indicators are:

1. Total Units Sold
2. Total Cost
3. Total Revenue
4. Total Gross Profit
5. Gross Profit Margin

The KPI cards respond to dashboard filtering, allowing users to evaluate selected periods and seasonal performance.

![Dynamic KPI Formulas](screenshots/09-dynamic-kpi-formulas.png)

## Dashboard Testing and Validation

### Test 1 — Seasonal Filtering

The Spring season was selected to validate dashboard interactivity and KPI recalculation.

| KPI | Expected Result |
|---|---:|
| Units Sold | 355,267 |
| Total Cost | $14,833,155 |
| Total Revenue | $26,546,804 |
| Gross Profit | $11,713,649 |
| Gross Profit Margin | 44.12% |

![Season Filter Test](screenshots/02-dynamic-kpi-season-filter-test.png)

### Test 2 — Date Filtering

The 2015 period was selected to validate timeline filtering and dynamic KPI updates.

| KPI | Expected Result |
|---|---:|
| Units Sold | 289,517 |
| Total Cost | $12,495,428 |
| Total Revenue | $22,405,052 |
| Gross Profit | $9,909,624 |
| Gross Profit Margin | 44.23% |

![Date Filter Test](screenshots/03-dynamic-kpi-date-filter-test.png)

## Data Quality Assessment

The dataset was reviewed to identify missing values, invalid quantities, calculation inconsistencies and potential duplicate records.

| Validation Check | Result |
|---|---|
| Total records assessed | 113,036 |
| Missing values in original fields | None identified |
| Non-positive order quantities | None identified |
| Negative unit prices or costs | None identified |
| Financial calculation consistency | Validated |
| Identical-looking excess records | 1,178 |

Identical-looking records were retained because the dataset does not provide unique transaction identifiers to establish whether they represent genuine duplicate transactions.

## Business Recommendations

1. Prioritise inventory and marketing investment in high-performing bike products.
2. Strengthen promotional activities during profitable seasons.
3. Develop targeted campaigns for adult customers.
4. Increase marketing and operational readiness during high-performing sales days.
5. Review lower-performing product categories to identify growth opportunities.
6. Monitor gross profit margins alongside revenue performance.
7. Compare equivalent reporting periods when assessing annual growth.

![Business Insights](screenshots/04-business-insights-and-recommendations.png)

## Dashboard Enhancement — Before and After

### Original Dashboard

![Original Dashboard](screenshots/01-original-sales-dashboard.png)

### Enhanced Dashboard

![Enhanced Dashboard](screenshots/05-enhanced-sales-dashboard.png)

| Original Dashboard | Enhanced Dashboard |
|---|---|
| Manually displayed KPI values | Dynamic KPI cards |
| Four performance indicators | Five performance indicators |
| Incorrect currency formatting on quantity | Correct numerical formatting |
| Limited chart descriptions | Improved chart titles |
| Limited documented testing | Seasonal and date filter testing |
| Dashboard-focused reporting | Documented insights and recommendations |

## Project Limitations

- The dataset was obtained from a training exercise.
- Unique transaction identifiers were unavailable.
- The underlying currency denomination was not independently established.
- The 2016 dataset covers January to July and should not be directly compared with complete reporting years.
- Historical sales performance does not guarantee future business results.

## Project Resources

- [Dashboard Files](dashboards/)
- [Screenshots and Testing Evidence](screenshots/)

## Project Attribution

This project was developed from a training-based dataset and independently enhanced by Amaka Blessing Ejibendu.

My technical contributions include:

- Data quality assessment
- Data transformation and financial calculations
- Pivot Table analysis
- Interactive dashboard development
- Dynamic KPI implementation
- Dashboard functionality testing
- Business insight generation
- Technical documentation

## Connect With Me

**Amaka Blessing Ejibendu**

Data Analyst | AI Prompt Engineering & Automation Engineer | UI/UX Designer

- [GitHub Profile](https://github.com/amyblessyn)
- [Professional Portfolio Website](https://amyblessyn.github.io/Amaka-ai-engineering-portfolio/)
- [AI Engineering Portfolio](https://github.com/amyblessyn/Amaka-ai-engineering-portfolio)

---

**Project Status: Completed**
