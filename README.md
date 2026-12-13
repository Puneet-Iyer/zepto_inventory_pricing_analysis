# Zepto Inventory and Pricing Analysis (PostgreSQL)

## Project Overview

This project uses PostgreSQL to explore a Zepto product inventory dataset and investigate questions related to product availability, pricing, discounts, pack sizes, and category-level inventory.

The goal is to demonstrate how SQL can be used to prepare data, investigate business questions, summarize findings, and identify areas that may deserve further business review.

## Business Problem

An inventory or category-management team needs to understand how product availability and pricing vary across categories. For example:

- Which product categories have the highest proportion of out-of-stock items?
- Which categories offer the highest average discounts?
- Where is available inventory concentrated?
- How does average price per gram vary across categories?
- Are products priced above their category average also marked out of stock?

This analysis explores these questions using the fields available in the dataset.

## Project Objectives

1. Explore the dataset and understand its structure.
2. Identify missing values and repeated product names.
3. Clean records with an MRP of zero.
4. Convert MRP and discounted selling prices from paisa to rupees.
5. Analyze stock availability and inventory by category.
6. Compare average discounts and discounted selling prices.
7. Compare product-level price per gram across categories.
8. Examine stockouts among products priced above their category average.

## Dataset

The `sku_id` column is defined as a `SERIAL` primary key in PostgreSQL, which automatically generates a unique ID for each inserted record.

- `sku_id`
- `category`
- `name`
- `mrp`
- `discountPercent`
- `availableQuantity`
- `discountedSellingPrice`
- `weightInGms`
- `outOfStock`
- `quantity`


**Dataset Source:** [Zepto Inventory Dataset – Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset)

The dataset was downloaded from Kaggle and used for this PostgreSQL inventory and pricing analysis.

The dataset was imported into a PostgreSQL table named `zepto` for analysis.

**Note:** Refer to the original Kaggle dataset page for licensing and usage terms.

## Tools and Technologies

- **PostgreSQL** — database and SQL analysis
- **SQL** — data exploration, cleaning, aggregation, and business analysis

## SQL Concepts Demonstrated

- `CREATE TABLE`
- `SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`
- `GROUP BY` and `HAVING`
- Aggregate functions: `COUNT`, `SUM`, `AVG`
- Conditional aggregation using `CASE WHEN`
- Common Table Expressions (CTEs)
- `JOIN`
- `UPDATE` and `DELETE`
- Numeric calculations and `ROUND`

## Analysis and Key Findings

### 1. Category-level stockouts

- Biscuits has the highest reported out-of-stock share at **28.57%** (42 of 147 products).
- Beverages and Dairy, Bread & Batter follow at **21.71%** (28 of 129 each).
- Munchies and Cooking Essentials have the highest out-of-stock counts in the reported results, with **64 each**.
- Personal Care and Paan Corner have the lowest reported stockout rate at **6.10%** (21 of 344 each).

**Potential business consideration:** Review replenishment patterns and availability for categories with higher stockout shares.

### 2. Average discount by category

- Fruits & Vegetables has the highest reported average discount at **15.46%**, with an average discounted selling price of **₹39.84**.
- Meats, Fish & Eggs follows at **11.03%**, with an average discounted selling price of **₹164.10**.
- Chocolates & Candies, Ice Cream & Desserts, and Packaged Food have an average discount of **8.32%**, with an average discounted selling price of **₹141.08**.
- Biscuits follows at **8.24%**, with an average discounted selling price of **₹52.78**.

**Potential business consideration:** Compare discounting patterns with sales performance before deciding whether discount levels are effective.

### 3. Available inventory by category

- Munchies and Cooking Essentials had the highest available inventory, with **2,186 units each** and **450 in-stock product records each**.
- Packaged Food, Ice Cream & Desserts, and Chocolates & Candies follow with **1,521 available units each**.
- Personal Care and Paan Corner have 1,458 available units each.
- Meats, Fish & Eggs has the lowest reported available quantity at **152 units**, followed by Fruits & Vegetables at 275 units.

**Potential business consideration:** Categories with lower available inventory may warrant closer monitoring to ensure product availability. Categories with higher inventory levels should also be evaluated against actual customer demand before making replenishment or allocation decisions.

**Calculation note:** Available quantity represents the sum of the `availableQuantity` field for each category. In-stock items are counted separately using the `outOfStock` field.

### 4. Average price per gram (₹/gram)

- Fruits & Vegetables has the lowest average price per gram at **₹0.2534**, with an average pack weight of **331g**.
- Biscuits follows at **₹0.3560**, with an average pack weight of **188g**.
- Personal Care and Paan Corner have the highest average price per gram at **₹1.8503**, with an average pack weight of **235g**.
- Health & Hygiene follows closely at **₹1.8250**, with an average pack weight of **318g**.

The analysis compares average product-level price per gram with average pack weight and average discounted selling price.

**Calculation note:** The query takes the average of each product's price-per-gram ratio. This is not the same as dividing a category's total selling price by its total weight.

### 5. Above-category-average-priced products and stockouts

- Six categories each have 10 out-of-stock products priced above their category average in the reported results.
- Meats, Fish & Eggs has a reported stockout share of **20.00%** (6 out of 30) among the above-average-priced products shown.

**Potential business consideration:** These products may deserve an inventory review. The dataset does not contain transaction-level sales, sales volume, or profit margins, so the analysis cannot quantify lost revenue or profit.

## Data Preparation Notes

- Rows with an MRP of zero are inspected and then deleted by the script.
- MRP and discounted selling price are divided by 100 to convert paisa into rupees.
- The script checks for `NULL` values across the main product fields.
- Repeated product names are identified by counting SKU records with the same name. Repeated names are not automatically treated as duplicate records because separate SKUs may represent different product variants or listings.
- Run the price-conversion `UPDATE` statement only once on the imported source data. If you need to rerun the analysis from the beginning, reload the original dataset first to avoid converting the prices multiple times.

**Important:** Run the cleaning statements on a working copy of the source data if you need to preserve the original dataset. The `DELETE` and `UPDATE` statements modify the table.

## Repository Structure

```text
zepto-inventory-pricing-analysis/
├── zepto_inventory_analysis.sql
└── README.md
```

## Limitations and Further Analysis

This analysis is based on the fields available in the product inventory dataset. It does not include transaction-level sales, customer demand, replenishment lead times, or profit margins.

Possible next steps, if additional data becomes available:

- Compare stock availability with actual sales volume.
- Estimate stockout duration and replenishment frequency.
- Evaluate discounts against units sold and gross margin.
- Identify products with consistently low availability.
- Build a Power BI dashboard to communicate category-level findings.

## How to Run

1. Create a PostgreSQL database.
2. Create the `zepto` table using the `CREATE TABLE` statement in the SQL file.
3. Import the dataset into the table, ensuring its columns match the table structure.
4. Run the exploration and cleaning queries.
5. Run the five business-analysis queries.
6. Review the result sets and compare them with the findings documented above.

---

**Project focus:** Practical SQL analysis of product inventory, pricing, discounts, and stock availability using PostgreSQL.
