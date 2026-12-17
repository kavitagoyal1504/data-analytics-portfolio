USE warehouse_inventory;
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.unit_price,
    i.warehouse_location,
    i.available_quantity,
    i.reorder_level,
    i.last_updated
FROM products p
JOIN inventory i
    ON p.product_id = i.product_id
ORDER BY i.warehouse_location, p.product_name;
