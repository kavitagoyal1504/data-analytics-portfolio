-- WAREHOUSE INVENTORY ANALYSIS
USE warehouse_inventory;

INSERT INTO products
(product_id, product_name, category, unit_price)
VALUES
(101, 'Laptop', 'Electronics', 750.00),
(102, 'Keyboard', 'Accessories', 25.00),
(103, 'Mouse', 'Accessories', 15.00),
(104, 'Monitor', 'Electronics', 180.00),
(105, 'Printer', 'Electronics', 220.00),
(106, 'USB Cable', 'Accessories', 8.00),
(107, 'Headphones', 'Electronics', 65.00),
(108, 'Webcam', 'Electronics', 55.00),
(109, 'Office Chair', 'Furniture', 140.00),
(110, 'Desk', 'Furniture', 200.00),
(111, 'Notebook', 'Stationery', 5.00),
(112, 'Pen Set', 'Stationery', 12.00),
(113, 'Router', 'Electronics', 95.00),
(114, 'External Hard Drive', 'Electronics', 110.00),
(115, 'Laptop Stand', 'Accessories', 30.00);

INSERT INTO inventory
(product_id, warehouse_location, available_quantity,
 reorder_level, last_updated)
VALUES
(101, 'WH-A', 150, 50, '2026-12-15'),
(102, 'WH-A', 30, 40, '2026-12-15'),
(103, 'WH-A', 200, 50, '2026-12-15'),
(104, 'WH-A', 80, 30, '2026-12-15'),
(105, 'WH-A', 25, 30, '2026-12-15'),
(106, 'WH-A', 500, 100, '2026-12-15'),
(107, 'WH-B', 45, 50, '2026-12-15'),
(108, 'WH-B', 90, 25, '2026-12-15'),
(109, 'WH-B', 35, 20, '2026-12-15'),
(110, 'WH-B', 18, 25, '2026-12-15'),
(111, 'WH-B', 600, 100, '2026-12-15'),
(112, 'WH-C', 250, 75, '2026-12-15'),
(113, 'WH-C', 20, 30, '2026-12-15'),
(114, 'WH-C', 65, 25, '2026-12-15'),
(115, 'WH-C', 40, 35, '2026-12-15'),
(101, 'WH-B', 60, 30, '2026-12-15'),
(102, 'WH-C', 75, 40, '2026-12-15'),
(103, 'WH-B', 120, 50, '2026-12-15'),
(104, 'WH-C', 15, 30, '2026-12-15'),
(105, 'WH-B', 55, 30, '2026-12-15');


INSERT INTO movements
(product_id, warehouse_location, movement_type,
 quantity, movement_date)
VALUES
(101, 'WH-A', 'INBOUND', 100, '2026-12-01'),
(101, 'WH-A', 'OUTBOUND', 25, '2026-12-02'),
(102, 'WH-A', 'INBOUND', 50, '2026-12-03'),
(102, 'WH-A', 'OUTBOUND', 20, '2026-12-04'),
(103, 'WH-A', 'INBOUND', 100, '2026-12-04'),
(103, 'WH-A', 'OUTBOUND', 40, '2026-12-05'),
(104, 'WH-A', 'INBOUND', 60, '2026-12-05'),
(104, 'WH-A', 'OUTBOUND', 15, '2026-12-06'),
(105, 'WH-A', 'INBOUND', 30, '2026-12-06'),
(105, 'WH-A', 'OUTBOUND', 10, '2026-12-07'),
(106, 'WH-A', 'INBOUND', 200, '2026-12-07'),
(106, 'WH-A', 'OUTBOUND', 75, '2026-12-08'),
(107, 'WH-B', 'INBOUND', 40, '2026-12-08'),
(107, 'WH-B', 'OUTBOUND', 15, '2026-12-09'),
(108, 'WH-B', 'INBOUND', 50, '2026-12-09'),
(108, 'WH-B', 'OUTBOUND', 20, '2026-12-10'),
(109, 'WH-B', 'INBOUND', 25, '2026-12-10'),
(109, 'WH-B', 'OUTBOUND', 10, '2026-12-11'),
(110, 'WH-B', 'INBOUND', 20, '2026-12-11'),
(110, 'WH-B', 'OUTBOUND', 12, '2026-12-12'),
(111, 'WH-B', 'INBOUND', 300, '2026-12-12'),
(111, 'WH-B', 'OUTBOUND', 100, '2026-12-13'),
(112, 'WH-C', 'INBOUND', 100, '2026-12-13'),
(112, 'WH-C', 'OUTBOUND', 35, '2026-12-14'),
(113, 'WH-C', 'INBOUND', 30, '2026-12-14'),
(113, 'WH-C', 'OUTBOUND', 15, '2026-12-15'),
(114, 'WH-C', 'INBOUND', 40, '2026-12-15'),
(114, 'WH-C', 'OUTBOUND', 10, '2026-12-15'),
(115, 'WH-C', 'INBOUND', 35, '2026-12-15'),
(115, 'WH-C', 'OUTBOUND', 10, '2026-12-15');



INSERT INTO stock_audit
(product_id, warehouse_location, system_quantity,
 physical_quantity, audit_date)
VALUES
(101, 'WH-A', 150, 148, '2026-12-15'),
(102, 'WH-A', 30, 30, '2026-12-15'),
(103, 'WH-A', 200, 195, '2026-12-15'),
(104, 'WH-A', 80, 85, '2026-12-15'),
(105, 'WH-A', 25, 23, '2026-12-15'),
(106, 'WH-A', 500, 500, '2026-12-15'),
(107, 'WH-B', 45, 42, '2026-12-15'),
(108, 'WH-B', 90, 90, '2026-12-15'),
(109, 'WH-B', 35, 37, '2026-12-15'),
(110, 'WH-B', 18, 15, '2026-12-15'),
(111, 'WH-B', 600, 600, '2026-12-15'),
(112, 'WH-C', 250, 245, '2026-12-15'),
(113, 'WH-C', 20, 20, '2026-12-15'),
(114, 'WH-C', 65, 63, '2026-12-15'),
(115, 'WH-C', 40, 42, '2026-12-15');


SELECT 'Products' AS table_name, COUNT(*) AS total_records
FROM products

UNION ALL

SELECT 'Inventory', COUNT(*)
FROM inventory

UNION ALL

SELECT 'Movements', COUNT(*)
FROM movements

UNION ALL

SELECT 'Stock Audit', COUNT(*)
FROM stock_audit;

