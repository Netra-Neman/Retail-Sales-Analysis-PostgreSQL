# Retail-Sales-Analysis-PostgreSQL
Retail Sales Analysis using PostgreSQL | Data cleaning, SQL queries, customer segmentation, sales performance analysis, and business insights from retail transaction data.

## Project overview

This project uses **PostgreSQL** to inspect and clean a retail sales table, then analyse the data through ten business questions. The SQL workflow covers table creation, schema validation, null checks, standardisation of gender labels, filtering, aggregation, customer-level analysis, and time-based analysis.

## Objectives

- Inspect the retail transaction table and its structure.
- Identify records with missing values and standardise gender labels.
- Compare sales revenue and transaction counts across product categories.
- Examine customer demographics and high-spending customers.
- Identify the highest-revenue month in each year.
- Understand customer reach by category and transaction activity by time of day.

## Tech stack

- **Database:** PostgreSQL
- **Language:** SQL
- **Core SQL concepts:** `SELECT`, `WHERE`, `GROUP BY`, aggregate functions, `COUNT(DISTINCT ...)`, `CASE`, Common Table Expressions (CTEs), `RANK()` window function, and sorting/limiting results.

## Dataset

The analysis uses a transaction-level table named `retail_sales`. The fields in the SQL script are:

| Column | Description |
|---|---|
| `transaction_id` | Unique transaction identifier (primary key) |
| `sale_date` | Transaction date |
| `sale_time` | Transaction time |
| `customer_id` | Customer identifier |
| `gender` | Customer gender label |
| `age` | Customer age |
| `category` | Product category |
| `price_per_unit` | Price per unit |
| `quantity` | Quantity recorded |
| `cogs` | Cost of goods sold |
| `total_sale` | Recorded transaction sale amount |

> The SQL script defines the table but does not include the source-data import process. Import the dataset before running the cleaning and analysis queries. The findings below are transcribed from the supplied project report's query-result screenshots and summaries.

## Analysis workflow

1. **Table setup and schema checks** — create `retail_sales`, rename the initially misspelled columns, inspect column names and data types, and check the record count.
2. **Data quality checks** — identify rows containing `NULL` values across the selected fields.
3. **Data cleaning** — delete rows with missing values and standardise `M`/`F` to `Male`/`Female`.
4. **Business analysis** — run ten queries to examine sales, customers, monthly trends, and transaction shifts.
5. **Validation** — check total records, overall sales, and duplicate transaction IDs.

## Business questions

| # | Business question | SQL techniques |
|---:|---|---|
| 1 | Retrieve transactions recorded on 5 November 2022 | Date filtering |
| 2 | Find Clothing transactions with quantity greater than 2 during November 2022 | Multiple filters, date range, `ORDER BY` |
| 3 | Calculate sales revenue and transaction count by category | `SUM`, `COUNT`, `GROUP BY` |
| 4 | Calculate the average age of customers purchasing Beauty products | `AVG`, `ROUND` |
| 5 | Identify transactions with sales exceeding 1,000 | Threshold filtering, descending sort |
| 6 | Compare transaction counts by gender and category | Grouped aggregation |
| 7 | Identify the best-selling month in each year | CTE, `EXTRACT`, `RANK()` |
| 8 | Find the five customers with the highest total spending | `SUM`, `GROUP BY`, `LIMIT` |
| 9 | Count unique customers in each category | `COUNT(DISTINCT ...)` |
| 10 | Compare transaction counts across Morning, Afternoon, and Evening | `CASE`, `COUNT`, `GROUP BY` |

## Key findings from the supplied report

| Area | Reported result |
|---|---|
| Category sales | Electronics: **313,810**; Clothing: **311,070**; Beauty: **286,840** |
| Average age — Beauty customers | **40.39 years** |
| Top customer by recorded sales | Customer ID **3**, with **38,440** |
| Next highest-spending customers | Customer ID 1: 30,750; Customer ID 5: 30,405 |
| Highest-sales month | December in both years shown |
| December 2022 sales | **72,880** |
| December 2023 sales | **69,145** |
| Unique customers by category | Clothing: **149**; Electronics: **144**; Beauty: **141** |
| Transactions by time shift | Evening: **1,062**; Morning: **558**; Afternoon: **377** |

These are the figures documented in the supplied report. They should be rechecked against fresh query outputs if the underlying dataset or cleaning steps change. The report does not provide the currency or unit for the sales values, so no currency symbol is assumed.

## Business value

- **Category planning:** category-level sales comparisons help identify the largest sales contributors.
- **Customer retention:** customer-level spending totals can help identify high-value customers for further retention analysis.
- **Seasonal planning:** December ranked as the highest-sales month in each year represented in the report, which can inform further investigation of year-end demand.
- **Operational planning:** evening transactions were the largest time-of-day group in the reported output, which may help inform staffing analysis.
- **Customer reach:** distinct-customer counts reveal differences in category reach.

## Repository structure

```text
retail-sales-analysis/
├── README.md
├── sql/
│   └── retail_sales_analysis.sql
├── reports/
│   └── Retail_Sales_Analysis_Project_Report.pdf
└── results/
    └── query_outputs/       
```

## How to run

1. Install PostgreSQL and open the project in pgAdmin or a SQL client.
2. Create or select a practice database.
3. Import the source retail dataset into the expected table structure, or use an appropriate import workflow after creating the table.
4. Review the `DROP TABLE IF EXISTS` statement before execution. It drops an existing table of the same name and its data.
5. Run the SQL script in sections, checking the results after table setup, cleaning, and each analysis query.

## Important implementation notes

- The script uses `DROP TABLE IF EXISTS retail_sales`; run it only in a practice database or when replacing the table is intentional.
- The cleaning section deletes rows with `NULL` values in the listed columns. For a production workflow, inspect and quantify affected rows and retain a raw copy before deletion.
- The script standardises `M` and `F`, but does not currently trim whitespace or standardise other possible label variants.
- `transaction_id` is a primary key, so duplicate IDs cannot be inserted into the table while that constraint is active.
- The SQL uses `FLOAT` for monetary fields. For financial-grade precision, consider PostgreSQL `NUMERIC(p,s)` after confirming the source data and desired scale.
- Transaction counts use `COUNT(transaction_id)` or `COUNT(*)`. These count rows; they represent distinct orders only if each row corresponds to one order.
- The time shifts are defined as Morning before 12:00, Afternoon from 12:00 to before 18:00, and Evening from 18:00 onward.

## Limitations and next steps

- Add the dataset import instructions and source attribution/licence details.
- Save fresh outputs for all ten queries so findings can be reproduced.
- Add data-quality checks for whitespace, invalid ranges, and consistency between `quantity`, `price_per_unit`, `cogs`, and `total_sale`.
- Consider using `NUMERIC` for monetary columns.
- Add charts or a dashboard if a visual analytics layer is developed.
- Validate whether the dataset's transaction grain is one row per transaction before describing row counts as order counts.

## Conclusion

This project demonstrates how PostgreSQL can be used to prepare and analyse retail transaction data for business-oriented questions. It applies foundational and intermediate SQL techniques to examine category sales, customer behaviour, monthly revenue patterns, and transaction timing. The results provide descriptive insights that can support further analysis and business planning.

---

**Project type:** SQL / Data Analytics  
**Primary tool:** PostgreSQL  
**Focus:** Retail sales, customer analysis, and business insights
