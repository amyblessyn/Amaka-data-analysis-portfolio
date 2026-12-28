
# RetailIntel — Power BI Executive Sales Dashboard

![Power BI](https://img.shields.io/badge/Power%20BI-Business%20Intelligence-F2C811)
![MySQL](https://img.shields.io/badge/Database-MySQL-00758F)
![DAX](https://img.shields.io/badge/DAX-Data%20Analysis-blue)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

**Developed by Amaka Blessing Ejibendu**

Data Analyst | AI Prompt Engineering & Automation Engineer | UI/UX Designer

## Project Overview

RetailIntel is an interactive business intelligence project developed using Microsoft Power BI and MySQL.

The project transforms a relational retail database into an executive sales dashboard that enables business users to monitor revenue, profitability, product performance, branch performance and sales channels.

It builds upon my RetailIntel SQL project, demonstrating an integrated database-to-dashboard analytical workflow.

## Executive Sales Dashboard

![RetailIntel Executive Dashboard](screenshots/10-retailintel-executive-sales-dashboard.png)

## Business Objectives

- Monitor retail revenue, cost and profitability.
- Analyse monthly sales trends.
- Compare product categories and retail branches.
- Identify the five most profitable products.
- Evaluate online and in-store sales performance.
- Enable interactive business analysis through slicers.
- Validate Power BI calculations against MySQL results.

## Tools and Technologies

- Microsoft Power BI Desktop
- MySQL Server
- MySQL Workbench
- MySQL Connector/NET
- Power Query
- Data Analysis Expressions (DAX)
- Relational Data Modelling
- Data Visualisation
- Business Intelligence

## Dataset Overview

The project uses a synthetic retail dataset representing business activities across six Nigerian retail locations during 2025.

| Dataset | Records |
|---|---:|
| Customers | 200 |
| Branches | 6 |
| Products | 30 |
| Orders | 1,000 |
| Order items | 2,038 |
| Calendar dates | 365 |

The dataset is fictional and was developed for educational and professional portfolio demonstration.

## Analytical Workflow

```mermaid
flowchart TD
    A[MySQL Database] --> B[Power BI Connection]
    B --> C[Power Query]
    C --> D[Data Quality and Transformation]
    D --> E[Relational Data Model]
    E --> F[Calendar Dimension]
    F --> G[DAX Measures]
    G --> H[SQL Result Reconciliation]
    H --> I[Interactive Executive Dashboard]
    I --> J[Business Insights]
```

## Data Connection and Transformation

Power BI was connected directly to the RetailIntel MySQL database using MySQL Connector/NET.

Data preparation included:

- Importing five relational database tables.
- Reviewing column quality and distribution.
- Enabling full dataset profiling.
- Assigning appropriate data types.
- Removing redundant relationship navigation columns.
- Retaining primary and foreign keys.
- Excluding the redundant SQL validation view from the report model.

![MySQL Connection](screenshots/01-mysql-database-connection.png)

![Data Quality](screenshots/02-power-query-data-quality.png)

![Power Query Transformation](screenshots/03-power-query-data-transformation.png)

## Relational Data Model

The model uses a combination of operational and dimension tables, with active one-to-many relationships and single-direction filtering.

| Primary Table | Related Table | Relationship Key |
|---|---|---|
| branches | orders | branch_id |
| customers | orders | customer_id |
| orders | order_items | order_id |
| products | order_items | product_id |
| Calendar | orders | Date / order_date |

![Relational Model](screenshots/04-relational-data-model.png)

### Calendar Dimension

A dedicated Calendar table was created using DAX to support chronological, monthly, quarterly and annual reporting.

![Calendar Dimension](screenshots/05-calendar-table-and-date-relationship.png)

## DAX Measures

Six core financial and operational measures were developed.

| Measure | Calculation |
|---|---|
| Total Revenue | Quantity × Unit Price × (1 − Discount Rate) |
| Total Cost | Quantity × Unit Cost |
| Gross Profit | Revenue − Total Cost |
| Gross Profit Margin | Gross Profit ÷ Revenue |
| Total Units Sold | Sum of completed order quantities |
| Completed Orders | Distinct completed order IDs |

Revenue, cost, profit and units sold exclude cancelled and returned orders.

![DAX Financial Measures](screenshots/06-dax-financial-measures.png)

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | ₦22,542,760 |
| Total Cost | ₦14,373,250 |
| Gross Profit | ₦8,169,510 |
| Gross Profit Margin | 36.24% |
| Total Units Sold | 2,679 |
| Completed Orders | 850 |

## Cross-Platform Data Validation

All six Power BI KPI results were reconciled against the independently calculated MySQL results.

| KPI | MySQL | Power BI | Status |
|---|---:|---:|---|
| Revenue | ₦22,542,760 | ₦22,542,760 | Passed |
| Cost | ₦14,373,250 | ₦14,373,250 | Passed |
| Gross Profit | ₦8,169,510 | ₦8,169,510 | Passed |
| Profit Margin | 36.24% | 36.24% | Passed |
| Units Sold | 2,679 | 2,679 | Passed |
| Completed Orders | 850 | 850 | Passed |

**Validation result: 6 out of 6 KPIs matched.**

![KPI Validation](screenshots/07-kpi-validation-against-mysql.png)

## Interactive Dashboard Features

The dashboard contains five analytical visualisations:

- Monthly Revenue and Profit Trend
- Revenue by Product Category
- Gross Profit by Branch
- Revenue by Sales Channel
- Top 5 Products by Gross Profit

Interactive slicers include:

- Month
- Branch
- Product Category
- Sales Channel

### Monthly Slicer Validation

November recorded revenue of ₦3,186,410.

![Monthly Filter Test](screenshots/08-monthly-slicer-validation.png)

### Branch Slicer Validation

RetailIntel Lagos recorded gross profit of ₦2,269,550.

![Branch Filter Test](screenshots/09-branch-slicer-validation.png)

## Key Business Findings

- November recorded the highest monthly revenue.
- Lagos was the most profitable retail branch.
- Casual Sneakers was the most profitable individual product, generating ₦617,300 in gross profit.
- In-store sales contributed approximately 55.54% of total revenue.
- The business achieved an overall gross profit margin of 36.24%.

## Business Recommendations

- Investigate the factors contributing to November's strong performance.
- Review high-performing products when planning inventory and promotions.
- Study the operational practices of the Lagos branch.
- Develop targeted strategies for lower-performing retail locations.
- Monitor discounting and profitability alongside sales revenue.

## Project Files

- [Power BI Dashboard](dashboards/RetailIntel_PowerBI_Dashboard.pbix)
- [Screenshots and Validation Evidence](screenshots/)
- [Related RetailIntel MySQL Project](../02-sql-retail-analysis/)

## How to Run the Project

1. Install Microsoft Power BI Desktop.
2. Download and open the PBIX dashboard file.
3. Explore the imported dataset using the report slicers.
4. To refresh from MySQL, install MySQL Connector/NET and recreate the RetailIntel database using the related SQL project.
5. Configure the database connection using your own local credentials.

## Project Limitations

- The dataset is synthetic and does not represent an actual retail company.
- The reporting period covers one calendar year.
- Gross profit excludes other operating expenses.
- Refreshing the report requires access to the underlying MySQL database.

## Technical Skills Demonstrated

- Database integration
- Power Query transformation
- Data quality assessment
- Relational data modelling
- DAX development
- Cross-platform result validation
- Interactive dashboard design
- Top N product analysis
- Business intelligence reporting
- Analytical storytelling

## Author

**Amaka Blessing Ejibendu**

- [GitHub Profile](https://github.com/amyblessyn)
- [AI Engineering Portfolio](https://github.com/amyblessyn/Amaka-ai-engineering-portfolio)
- [Professional Portfolio Website](https://amyblessyn.github.io/Amaka-ai-engineering-portfolio/)

---

**Project Status: Completed**
