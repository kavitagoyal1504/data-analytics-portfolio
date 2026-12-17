-- WAREHOUSE INVENTORY ANALYSIS PROJECT
USE warehouse_inventory;

-- QUERY 1: IDENTIFY LOW-STOCK PRODUCTS

SELECT
    p.product_name,
    i.warehouse_location,
    i.available_quantity,
    i.reorder_level
FROM products p
JOIN inventory i
    ON p.product_id = i.product_id
WHERE i.available_quantity < i.reorder_level;


-- QUERY 2: CLASSIFY INVENTORY STATUS

SELECT
    p.product_name,
    i.warehouse_location,
    i.available_quantity,
    i.reorder_level,
    CASE
        WHEN i.available_quantity < i.reorder_level
        THEN 'LOW STOCK'
        ELSE 'SUFFICIENT STOCK'
    END AS stock_status
FROM products p
JOIN inventory i
    ON p.product_id = i.product_id;


-- QUERY 3: CALCULATE TOTAL INVENTORY QUANTITY

SELECT
    SUM(available_quantity) AS total_inventory_units
FROM inventory;


-- QUERY 4: CALCULATE TOTAL INVENTORY VALUE

SELECT
    SUM(i.available_quantity * p.unit_price)
        AS total_inventory_value
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id;


-- QUERY 5: INVENTORY BY WAREHOUSE

SELECT
    warehouse_location,
    SUM(available_quantity) AS total_units
FROM inventory
GROUP BY warehouse_location
ORDER BY total_units DESC;


-- QUERY 6: COUNT PRODUCTS BY CATEGORY

SELECT
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category
ORDER BY total_products DESC;


-- QUERY 7: ANALYZE INBOUND MOVEMENTS

SELECT
    warehouse_location,
    SUM(quantity) AS total_inbound_units
FROM movements
WHERE movement_type = 'INBOUND'
GROUP BY warehouse_location;


-- QUERY 8: ANALYZE OUTBOUND MOVEMENTS

SELECT
    warehouse_location,
    SUM(quantity) AS total_outbound_units
FROM movements
WHERE movement_type = 'OUTBOUND'
GROUP BY warehouse_location;


-- QUERY 9: IDENTIFY STOCK DISCREPANCIES

SELECT
    p.product_name,
    s.warehouse_location,
    s.system_quantity,
    s.physical_quantity,
    (s.physical_quantity - s.system_quantity)
        AS stock_difference
FROM stock_audit s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.system_quantity <> s.physical_quantity;


-- QUERY 10: FIND LARGEST STOCK DISCREPANCIES

SELECT
    p.product_name,
    s.warehouse_location,
    s.system_quantity,
    s.physical_quantity,
    (s.physical_quantity - s.system_quantity)
        AS stock_difference
FROM stock_audit s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.system_quantity <> s.physical_quantity
ORDER BY ABS(s.physical_quantity - s.system_quantity) DESC;

