
# RetailIntel SQL | Retail Sales & Customer Intelligence

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1)
![SQL](https://img.shields.io/badge/SQL-Analytics-orange)
![Data Analysis](https://img.shields.io/badge/Data-Analysis-blue)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Project Author

**Amaka Blessing Ejibendu**

AI Prompt Engineering & Automation Engineer | Data Analyst | UI/UX Designer

## Project Overview

RetailIntel SQL is a relational database and business intelligence
project developed to analyse fictional Nigerian retail and
e-commerce transactions.

The project demonstrates database design, SQL querying, data
quality validation, sales analysis, customer segmentation,
profitability assessment and business recommendations.

## Business Objectives

- Evaluate revenue and profitability.
- Identify high-performing branches and products.
- Analyse customer purchasing behaviour.
- Monitor monthly revenue growth.
- Evaluate sales channels and discount performance.
- Identify cancellation and return patterns.

## Technologies

- MySQL Server 8.0
- MySQL Workbench
- SQL
- Relational Database Design
- Common Table Expressions
- Window Functions
- Data Quality Validation
- Business Intelligence

## Dataset Overview

| Dataset Component | Records |
|---|---:|
| Customers | 200 |
| Branches | 6 |
| Products | 30 |
| Orders | 1,000 |
| Order Items | 2,038 |
| Total Records | 3,274 |

The dataset is synthetic and covers January to December 2025.
All customer identities, transactions and prices are fictional.

## Database Architecture

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    BRANCHES ||--o{ ORDERS : processes
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : identifies
```

## Verified Business Performance

| KPI | Result |
|---|---:|
| Completed Orders | 850 |
| Active Customers | 194 |
| Units Sold | 2,679 |
| Total Revenue | NGN 22,542,760 |
| Total Cost | NGN 14,373,250 |
| Gross Profit | NGN 8,169,510 |
| Gross Profit Margin | 36.24% |
| Average Order Value | NGN 26,520.89 |
| Repeat-Purchase Rate | 88.66% |

![Business Performance KPIs](screenshots/08-business-performance-kpis.png)

## SQL Techniques Demonstrated

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Primary and foreign keys
- CHECK constraints
- CASE WHEN
- UNION ALL
- Common Table Expressions
- DENSE_RANK()
- LAG()
- SQL Views
- Aggregate functions
- Data reconciliation

## Business Analysis

### Monthly Sales Performance

November 2025 generated the highest revenue of NGN 3,186,410.

![Monthly Performance](screenshots/09-monthly-sales-performance.png)

### Branch Performance

Lagos was the most profitable branch, generating
NGN 2,269,550 in gross profit.

![Branch Performance](screenshots/10-branch-performance-analysis.png)

### Product Performance

Electronics was the most profitable category.
Casual Sneakers was the most profitable individual product.

![Product Analysis](screenshots/11-product-category-analysis.png)

### Customer Intelligence

Of the 194 purchasing customers, 172 completed more than
one order, representing a repeat-purchase rate of 88.66%.

![Customer Analysis](screenshots/14-repeat-customer-analysis.png)

### Advanced Revenue Analysis

Window functions were used to calculate month-on-month
revenue growth and customer rankings.

![Revenue Growth](screenshots/16-month-on-month-growth-analysis.png)

### Operational Performance

The project also evaluated sales channels, discount
profitability, cancellation rates, returns and payment methods.

![Operational Analysis](screenshots/19-cancellation-and-return-analysis.png)

## Data Quality and Verification

Validation checks included:

- Missing customer information
- Invalid product prices
- Invalid order quantities and discounts
- Missing relational references
- Duplicate order-product combinations
- Orders before customer registration
- Record-count verification
- Revenue, cost and gross profit reconciliation

![Data Quality Validation](screenshots/04-data-quality-validation.png)

![Final Reconciliation](screenshots/21-final-reconciliation-test.png)

## Business Recommendations

- Prioritize stock availability for profitable product categories.
- Investigate higher cancellation and return rates by branch.
- Evaluate discount strategies against gross profit margins.
- Support repeat-purchase engagement.
- Plan inventory and staffing using monthly demand patterns.
- Monitor sales channel and payment method performance.

## Analytical Limitations

- All records represent a synthetic training dataset.
- Cancelled and returned orders are excluded from
  completed sales revenue and product costs.
- Revenue is calculated after discounts.
- Gross profit excludes operating expenses.
- Customer segmentation uses illustrative business rules.
- Observed relationships do not establish causation.
- Recommendations are analytical suggestions, not measured
  commercial outcomes.

## How to Reproduce the Project

1. Install MySQL Server and MySQL Workbench.
2. Open the SQL scripts directory.
3. Execute scripts 01 and 02 to create the database.
4. Execute script 03 once on the empty tables.
5. Execute scripts 04 to 09 in sequence.
6. Compare results against the documented verification evidence.

## Project Files

- [SQL implementation scripts](sql-scripts/)
- [Testing and analysis screenshots](screenshots/)

## My Role and Technical Contributions

- Relational database design and implementation
- Synthetic data integration
- SQL analytical query development
- Data integrity and quality validation
- Customer segmentation
- Business performance analysis
- Advanced SQL window functions
- Results interpretation and reconciliation
- Technical documentation

## Professional Links

- [GitHub Profile](https://github.com/amyblessyn)
- [Professional Portfolio](https://amyblessyn.github.io/Amaka-ai-engineering-portfolio/)
- [AI Engineering Portfolio](https://github.com/amyblessyn/Amaka-ai-engineering-portfolio)

**Project Author: Amaka Blessing Ejibendu**
