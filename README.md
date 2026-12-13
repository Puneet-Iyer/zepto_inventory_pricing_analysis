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

The dataset contains product-level fields such as:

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

The SQL script assumes the dataset has been loaded into a PostgreSQL table named `zepto`.

> Add the original dataset source and license/usage information here before publishing, if available.

## Tools and Technologies

- **PostgreSQL** — database and SQL analysis
- **SQL** — data exploration, cleaning, aggregation, and business analysis
- **VS Code** — SQL development environment (if used)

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

- Ice Cream & Desserts and Packaged Food have the highest reported average discount at **8.32%**.
- Biscuits follows at **8.24%**.
- Their average discounted selling prices differ, showing that discount levels and selling prices should be considered together.

**Potential business consideration:** Compare discounting patterns with sales performance before deciding whether discount levels are effective.

### 3. Available inventory by category

The third query ranks categories by the sum of `availableQuantity` and also counts records marked as in stock.

The query output should be reviewed to identify where available units are concentrated. Category-level results are not stated here because no specific result figures were supplied with the project script.

### 4. Average price per gram

- Fruits & Vegetables has the lowest reported average price per gram at **0.2534**.
- Biscuits follows at **0.3560**.
- Ice Cream & Desserts, Chocolates & Candies, and Packaged Food are reported at **0.6122**.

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
