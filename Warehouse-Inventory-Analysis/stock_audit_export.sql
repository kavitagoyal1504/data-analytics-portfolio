USE warehouse_inventory;
SELECT
    s.audit_id,
    p.product_name,
    p.category,
    s.warehouse_location,
    s.system_quantity,
    s.physical_quantity,
    s.physical_quantity - s.system_quantity AS stock_difference,
    CASE
        WHEN s.physical_quantity < s.system_quantity THEN 'SHORTAGE'
        WHEN s.physical_quantity > s.system_quantity THEN 'EXCESS'
        ELSE 'MATCHED'
    END AS audit_status,
    s.audit_date
FROM stock_audit s
JOIN products p
    ON s.product_id = p.product_id
ORDER BY s.warehouse_location, p.product_name;
