-- =====================================================
-- ZEPTO INVENTORY AND PRICING ANALYSIS
-- Database: PostgreSQL
-- =====================================================

-- 1. TABLE CREATION
-- Use this when creating the table for the first time.

CREATE TABLE zepto (
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(8,2),
    discountPercent NUMERIC(5,2),
    availableQuantity INTEGER,
    discountedSellingPrice NUMERIC(8,2),
    weightInGms INTEGER,
    outOfStock BOOLEAN,
    quantity INTEGER
);


-- 2. DATA EXPLORATION

-- Count the number of rows.
SELECT COUNT(*)
FROM zepto;

-- Preview the dataset.
SELECT *
FROM zepto
LIMIT 10;

-- Identify rows containing NULL values in important columns.
SELECT *
FROM zepto
WHERE category IS NULL
   OR name IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR availableQuantity IS NULL
   OR discountedSellingPrice IS NULL
   OR weightInGms IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;

-- List distinct product categories.
SELECT DISTINCT category
FROM zepto
ORDER BY category;

-- Compare in-stock and out-of-stock product records.
SELECT
    COUNT(sku_id) AS product_count,
    outOfStock
FROM zepto
GROUP BY outOfStock;

-- Find product names associated with multiple SKU records.
SELECT
    name,
    COUNT(sku_id) AS number_of_skus
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY number_of_skus DESC;


-- 3. DATA CLEANING

-- Inspect products with an MRP of zero.
SELECT *
FROM zepto
WHERE mrp = 0;

-- Remove records with an MRP of zero.
DELETE FROM zepto
WHERE mrp = 0;

-- Convert MRP and discounted selling price from paisa to rupees.
UPDATE zepto
SET
    mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

-- Verify the converted prices.
SELECT
    mrp,
    discountedSellingPrice
FROM zepto;


-- =====================================================
-- 4. BUSINESS ANALYSIS
-- =====================================================

/*
QUESTION 1:
Which categories have the highest share of out-of-stock products,
and how many out-of-stock products does each category have?
*/

SELECT
    category,
    COUNT(*) AS total_products,
    SUM(CASE WHEN outOfStock THEN 1 ELSE 0 END) AS out_of_stock_products,
    ROUND(
        SUM(CASE WHEN outOfStock THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS out_of_stock_percent
FROM zepto
WHERE category IS NOT NULL
GROUP BY category
ORDER BY out_of_stock_percent DESC;

/*
KEY FINDINGS:
Across all 14 categories, Biscuits has the highest out-of-stock share
at 28.57% (42 of 147 products), followed by Beverages and Dairy,
Bread & Batter at 21.71% (28 of 129 each).

By out-of-stock product count, Munchies and Cooking Essentials have
the highest counts, with 64 each out of 514 products (12.45%).
Personal Care and Paan Corner have the lowest reported stockout rate
at 6.10% (21 of 344 each).
*/


/*
QUESTION 2:
Which categories offer the highest average discount percentage,
and how does that compare with their average discounted selling price?
*/

SELECT
    category,
    ROUND(AVG(discountPercent), 2) AS average_discount_percent,
    ROUND(AVG(discountedSellingPrice), 2) AS average_discounted_price
FROM zepto
WHERE category IS NOT NULL
GROUP BY category
ORDER BY AVG(discountPercent) DESC;

/*
KEY FINDINGS:
Fruits & Vegetables has the highest average discount at 15.46%,
with an average discounted selling price of 39.84.

Meats, Fish & Eggs follows at 11.03%, with an average discounted
selling price of 164.10.

Chocolates & Candies, Ice Cream & Desserts, and Packaged Food
have an average discount of 8.32%, with an average discounted
selling price of 141.08. Biscuits follows at 8.24%, with an
average discounted selling price of 52.78.

The comparison shows that categories with higher average discounts
can have different average discounted selling prices.

Note: The discount column is kept numeric for correct sorting.
Add a percent sign only when formatting the result for presentation.
*/


/*
QUESTION 3:
Which categories hold the highest total available inventory
(availableQuantity), and how does stock availability line up
with total units available?
*/

SELECT
    category,
    SUM(CASE WHEN outOfStock = FALSE THEN 1 ELSE 0 END) AS in_stock_items,
    SUM(availableQuantity) AS total_available_quantity
FROM zepto
WHERE category IS NOT NULL
GROUP BY category
ORDER BY total_available_quantity DESC;


/*
KEY FINDINGS:
Munchies and Cooking Essentials have the highest available inventory,
with 2,186 units each and 450 in-stock product records each.

Packaged Food, Ice Cream & Desserts, and Chocolates & Candies
follow with 1,521 available units each.

Personal Care and Paan Corner have 1,458 available units each.
Meats, Fish & Eggs has the lowest reported available quantity
at 152 units, followed by Fruits & Vegetables at 275 units.

The results show differences in available inventory across categories.
However, actual customer demand and sales data would be needed
to determine whether inventory levels are sufficient.
*/


/*
QUESTION 4:
Which categories have the lowest and highest average price per gram,
and how does that relate to average pack size (weightInGms)
and discounted selling price?
*/

WITH category_unit_value AS (
    SELECT
        category,
        ROUND(AVG(discountedSellingPrice / weightInGms), 4) AS avg_price_per_gram,
        ROUND(AVG(weightInGms), 0) AS avg_weight_grams,
        ROUND(AVG(discountedSellingPrice), 2) AS avg_discounted_price
    FROM zepto
    WHERE category IS NOT NULL
      AND weightInGms > 0
    GROUP BY category
)
SELECT
    category,
    avg_price_per_gram,
    avg_weight_grams,
    avg_discounted_price
FROM category_unit_value
ORDER BY avg_price_per_gram ASC;


/*
KEY FINDINGS:
Fruits & Vegetables has the lowest average price per gram at 0.2534
(331g average weight and 39.84 average discounted price), followed
by Biscuits at 0.3560 (188g and 52.78).

Personal Care and Paan Corner have the highest average price per gram
at 1.8503 (235g average weight).

Health & Hygiene follows at 1.8250 (318g average weight).

Comparing average weight and price per gram shows that unit value
can differ across categories even when average pack weights are similar.

Interpretation note: This calculates the unweighted average of each
product's price-per-gram ratio, not total category price divided by
total category weight.
*/


/*
QUESTION 5:
Within each category, which items are priced above that category's
average discounted selling price, and how many of those higher-priced
items are out of stock?
*/

WITH category_avg_price AS (
    SELECT
        category,
        AVG(discountedSellingPrice) AS avg_category_price
    FROM zepto
    WHERE category IS NOT NULL
      AND discountedSellingPrice IS NOT NULL
    GROUP BY category
)
SELECT
    z.category,
    COUNT(*) AS above_avg_price_items,
    SUM(CASE WHEN z.outOfStock = TRUE THEN 1 ELSE 0 END) AS out_of_stock_items,
    ROUND(
        SUM(CASE WHEN z.outOfStock = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS stockout_percent
FROM zepto z
JOIN category_avg_price cap
    ON z.category = cap.category
WHERE z.discountedSellingPrice > cap.avg_category_price
GROUP BY z.category
ORDER BY out_of_stock_items DESC, stockout_percent DESC;

/*
KEY FINDINGS:
Six categories each have 10 out-of-stock items priced above their
respective category average: Biscuits (16.67%), Chocolates & Candies
(7.09%), Ice Cream & Desserts (7.09%), Packaged Food (7.09%),
Munchies (6.33%), and Cooking Essentials (6.33%).

Meats, Fish & Eggs has the highest stockout share among the reported
top rows at 20.00% (6 out of 30 items).

BUSINESS INTERPRETATION:
These results identify above-category-average-priced products that
are currently marked out of stock. This may warrant further review
by the inventory team, particularly in categories with a higher
stockout share.

However, the dataset does not include transaction-level sales,
sales volume, or profit-margin information. Therefore, this analysis
cannot establish how much revenue or profit may have been lost.
Sales and margin data would be needed to quantify the financial impact.
*/
