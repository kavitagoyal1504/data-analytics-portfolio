USE warehouse_inventory;
-- STOCK AUDIT ANALYSIS

-- 1. View all stock audit records
SELECT *
FROM stock_audit;

-- 2. Calculate stock discrepancies
SELECT
    audit_id,
    product_id,
    warehouse_location,
    system_quantity,
    physical_quantity,
    physical_quantity - system_quantity AS stock_difference,
    CASE
        WHEN physical_quantity - system_quantity < 0
            THEN 'SHORTAGE'
        WHEN physical_quantity - system_quantity > 0
            THEN 'EXCESS'
        ELSE 'MATCHED'
    END AS audit_status
FROM stock_audit;

-- 3. Find records with discrepancies
SELECT
    product_id,
    warehouse_location,
    system_quantity,
    physical_quantity,
    physical_quantity - system_quantity AS stock_difference
FROM stock_audit
WHERE system_quantity <> physical_quantity
ORDER BY ABS(physical_quantity - system_quantity) DESC;

-- 4. Warehouse-wise discrepancy summary
SELECT
    warehouse_location,
    COUNT(*) AS audited_items,
    SUM(system_quantity) AS system_units,
    SUM(physical_quantity) AS physical_units,
    SUM(physical_quantity - system_quantity) AS net_difference
FROM stock_audit
GROUP BY warehouse_location
ORDER BY warehouse_location;

-- 5. Overall audit summary
SELECT
    COUNT(*) AS total_audit_records,
    SUM(CASE WHEN system_quantity <> physical_quantity THEN 1 ELSE 0 END) AS discrepancy_records,
    SUM(CASE WHEN system_quantity = physical_quantity THEN 1 ELSE 0 END) AS matched_records
FROM stock_audit;
